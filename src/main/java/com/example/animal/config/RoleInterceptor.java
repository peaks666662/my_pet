package com.example.animal.config;

import com.example.animal.common.RequireRole;
import com.example.animal.common.UserRole;
import com.example.animal.entity.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * 权限拦截器
 * 优化点：
 * 1. 增加日志调试，快速定位角色解析/权限判断问题
 * 2. 修复角色解析容错（避免fromCode失败导致角色为GUEST）
 * 3. 强化super_admin最高权限逻辑
 * 4. 优化未登录/角色为空的处理
 */
public class RoleInterceptor implements HandlerInterceptor {

    // 增加日志组件，排查权限问题
    private static final Logger logger = LoggerFactory.getLogger(RoleInterceptor.class);

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        // 非Controller方法直接放行
        if (!(handler instanceof HandlerMethod)) {
            return true;
        }

        HandlerMethod handlerMethod = (HandlerMethod) handler;
        String requestURI = request.getRequestURI();
        String methodName = handlerMethod.getMethod().getName();

        // 优先检查方法上的注解，没有则检查类上的注解
        RequireRole requireRole = handlerMethod.getMethodAnnotation(RequireRole.class);
        if (requireRole == null) {
            requireRole = handlerMethod.getBeanType().getAnnotation(RequireRole.class);
        }

        // 没有权限注解，直接放行（打印日志，方便调试）
        if (requireRole == null) {
            logger.debug("【权限拦截】接口[{}]无@RequireRole注解，直接放行", requestURI);
            return true;
        }

        // ===================== 核心：修复角色解析逻辑 =====================
        // 获取当前登录用户
        User loginUser = (User) request.getSession().getAttribute("loginUser");
        UserRole currentRole = UserRole.GUEST; // 默认游客

        // 1. 登录用户角色解析（增加容错+日志）
        if (loginUser != null) {
            String userRoleStr = loginUser.getUserRole();
            logger.info("【权限拦截】登录用户[{}]，数据库角色值：{}", loginUser.getUsername(), userRoleStr);

            // 角色值为空 → 仍为游客
            if (userRoleStr == null || userRoleStr.trim().isEmpty()) {
                logger.warn("【权限拦截】用户[{}]的userRole字段为空，视为游客", loginUser.getUsername());
            } else {
                // 修复：fromCode失败时打印日志，避免直接返回GUEST（增加兜底）
                try {
                    currentRole = UserRole.fromCode(userRoleStr.trim());
                } catch (IllegalArgumentException e) {
                    logger.error("【权限拦截】用户[{}]的角色[{}]解析失败（fromCode异常），视为游客",
                            loginUser.getUsername(), userRoleStr, e);
                    // 兜底：若角色是super_admin（数据库可能写的是super_admin，枚举code不匹配），强制设为超级管理员
                    if ("super_admin".equals(userRoleStr.trim()) || "SUPER_ADMIN".equals(userRoleStr.trim())) {
                        currentRole = UserRole.SUPER_ADMIN;
                        logger.info("【权限拦截】兜底处理：将用户[{}]角色强制设为SUPER_ADMIN", loginUser.getUsername());
                    }
                }
            }
        } else {
            logger.warn("【权限拦截】接口[{}]需要权限，但用户未登录（视为游客）", requestURI);
        }

        // ===================== 核心：修复权限判断逻辑 =====================
        UserRole requiredRole = requireRole.value();
        logger.info("【权限拦截】接口[{}]需要角色：{}，当前用户角色：{}",
                requestURI, requiredRole.getName(), currentRole.getName());

        // 2. 超级管理员（SUPER_ADMIN）拥有所有权限，直接放行（最高权限）
        if (UserRole.SUPER_ADMIN.equals(currentRole)) {
            logger.info("【权限拦截】用户是超级管理员，直接放行接口[{}]", requestURI);
            return true;
        }

        // 3. 普通角色权限检查（调用hasPermission）
        if (!currentRole.hasPermission(requiredRole)) {
            // 权限不足，返回403
            logger.warn("【权限拦截】用户角色[{}]无权限访问接口[{}]（需要{}）",
                    currentRole.getName(), requestURI, requiredRole.getName());

            if (isAjaxRequest(request)) {
                // Ajax请求返回JSON
                response.setContentType("application/json;charset=UTF-8");
                response.getWriter().write("{\"code\":403,\"msg\":\"权限不足，需要" + requiredRole.getName() + "及以上角色\"}");
            } else {
                // 普通请求重定向到403页面
                response.sendRedirect("/error/403");
            }
            return false;
        }

        // 权限通过
        logger.debug("【权限拦截】用户角色[{}]有权限访问接口[{}]", currentRole.getName(), requestURI);
        return true;
    }

    /**
     * 判断是否为Ajax请求
     */
    private boolean isAjaxRequest(HttpServletRequest request) {
        String header = request.getHeader("X-Requested-With");
        return "XMLHttpRequest".equals(header);
    }
}