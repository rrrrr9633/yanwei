package com.yanwei.platform.web;

import com.yanwei.order.service.OrderService;
import com.yanwei.order.web.dto.OrderBoardView;
import com.yanwei.platform.common.ApiResult;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/mod")
public class ModuleBusController {

    private final OrderService orderService;

    public ModuleBusController(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping("/manifest")
    public ResponseEntity<ApiResult<Map<String, Object>>> manifest(
            @RequestParam(required = false) String pack) {
        if (!supported(pack)) return unsupportedPack();
        Map<String, Object> operation = new LinkedHashMap<>();
        operation.put("op", "orders.board");
        operation.put("description", "查询销售订单看板");
        operation.put("args", Map.of(
                "kw", "关键词", "cust", "客户编码", "year", "年份",
                "from", "订单日期起", "to", "订单日期止", "pay", "回款状态",
                "type", "订单类型", "status", "订单状态", "urgent", "是否急单"));
        Map<String, Object> manifest = new LinkedHashMap<>();
        manifest.put("protocol", "gooci.mod/v1");
        manifest.put("pack", "order");
        manifest.put("name", "订单管理");
        manifest.put("operations", java.util.List.of(operation));
        return ResponseEntity.ok(ApiResult.ok(manifest));
    }

    @PostMapping("/invoke")
    public ResponseEntity<ApiResult<Map<String, Object>>> invoke(@RequestBody(required = false) InvokeRequest request) {
        if (request == null || request.op() == null || request.op().isBlank()) {
            return ResponseEntity.badRequest().body(ApiResult.fail("缺少 op"));
        }
        String pack = request.pack() == null || request.pack().isBlank() ? "order" : request.pack();
        if (!supported(pack)) return unsupportedPack();
        if (!"orders.board".equals(request.op().trim())) {
            return ResponseEntity.badRequest().body(ApiResult.fail("不支持的 op: " + request.op()));
        }
        Map<String, Object> args = request.args() == null ? Map.of() : request.args();
        OrderBoardView board = orderService.board(
                text(args, "kw"), text(args, "cust"), text(args, "year"),
                text(args, "from"), text(args, "to"), text(args, "pay"),
                text(args, "type"), text(args, "status"), text(args, "urgent"));
        Map<String, Object> result = new LinkedHashMap<>();
        result.put("pack", "order");
        result.put("op", "orders.board");
        result.put("data", board);
        return ResponseEntity.ok(ApiResult.ok(result));
    }

    private static String text(Map<String, Object> args, String key) {
        Object value = args.get(key);
        return value == null ? null : value.toString();
    }

    private static boolean supported(String pack) {
        return pack == null || pack.isBlank() || "order".equals(pack);
    }

    private static ResponseEntity<ApiResult<Map<String, Object>>> unsupportedPack() {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(ApiResult.fail("未提供模块包"));
    }

    public record InvokeRequest(String pack, String op, Map<String, Object> args) {
    }
}
