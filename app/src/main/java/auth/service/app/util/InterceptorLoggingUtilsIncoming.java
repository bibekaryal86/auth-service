package auth.service.app.util;

import static net.logstash.logback.argument.StructuredArguments.keyValue;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Map;
import java.util.UUID;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.MDC;
import org.springframework.web.servlet.HandlerInterceptor;

@Slf4j
public class InterceptorLoggingUtilsIncoming implements HandlerInterceptor {

  private Map<String, Object> getHeapMetrics() {
    Runtime runtime = Runtime.getRuntime();

    final long totalMemory = runtime.totalMemory();
    final long freeMemory = runtime.freeMemory();
    final long usedMemory = totalMemory - freeMemory;
    final long maxMemory = runtime.maxMemory();

    return Map.of(
        "HeapUsed", usedMemory / (1024 * 1024),
        "HeapTotal", totalMemory / (1024 * 1024),
        "HeapMax", maxMemory / (1024 * 1024));
  }

  @Override
  public boolean preHandle(
      final HttpServletRequest request, final HttpServletResponse response, final Object handler) {
    MDC.put("requestId", UUID.randomUUID().toString());
    request.setAttribute("startTime", System.currentTimeMillis());

    log.info(
        "Request IN",
        // keyValue("requestId", requestId),
        keyValue("method", request.getMethod()),
        keyValue("uri", request.getRequestURI()),
        keyValue("contentLength", request.getContentLength()),
        keyValue("heap", getHeapMetrics()));
    return true;
  }

  @Override
  public void afterCompletion(
      final HttpServletRequest request,
      final HttpServletResponse response,
      final Object handler,
      final Exception ex) {
    final long duration = System.currentTimeMillis() - (Long) request.getAttribute("startTime");

    log.info(
        "Response OUT",
        // keyValue("requestId", requestId),
        keyValue("method", request.getMethod()),
        keyValue("uri", request.getRequestURI()),
        keyValue("status", response.getStatus()),
        keyValue("duration", duration),
        keyValue("heap", getHeapMetrics()));

    MDC.clear();
  }
}
