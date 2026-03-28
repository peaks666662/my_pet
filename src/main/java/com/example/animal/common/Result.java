package com.example.animal.common;

import lombok.Data;

/**
 * 统一响应结果类
 */
@Data
public class Result<T> {
    private Integer code; // 状态码：200成功，400失败，500异常等
    private String msg;   // 消息
    private T data;       // 数据

    // 成功响应（无数据）
    public static Result<?> success() {
        Result<?> result = new Result<>();
        result.setCode(200);
        result.setMsg("成功");
        return result;
    }

    // 成功响应（带消息）
    public static Result<?> success(String msg) {
        Result<?> result = new Result<>();
        result.setCode(200);
        result.setMsg(msg);
        return result;
    }

    // 成功响应（带数据）
    public static <T> Result<T> success(T data) {
        Result<T> result = new Result<>();
        result.setCode(200);
        result.setMsg("成功");
        result.setData(data);
        return result;
    }

    // 失败响应（带消息）
    public static Result<?> fail(String msg) {
        Result<?> result = new Result<>();
        result.setCode(400);
        result.setMsg(msg);
        return result;
    }

    // 异常响应
    public static Result<?> error(String msg) {
        Result<?> result = new Result<>();
        result.setCode(500);
        result.setMsg(msg);
        return result;
    }
}