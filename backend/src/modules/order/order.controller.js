"use strict";
var __runInitializers = (this && this.__runInitializers) || function (thisArg, initializers, value) {
    var useValue = arguments.length > 2;
    for (var i = 0; i < initializers.length; i++) {
        value = useValue ? initializers[i].call(thisArg, value) : initializers[i].call(thisArg);
    }
    return useValue ? value : void 0;
};
var __esDecorate = (this && this.__esDecorate) || function (ctor, descriptorIn, decorators, contextIn, initializers, extraInitializers) {
    function accept(f) { if (f !== void 0 && typeof f !== "function") throw new TypeError("Function expected"); return f; }
    var kind = contextIn.kind, key = kind === "getter" ? "get" : kind === "setter" ? "set" : "value";
    var target = !descriptorIn && ctor ? contextIn["static"] ? ctor : ctor.prototype : null;
    var descriptor = descriptorIn || (target ? Object.getOwnPropertyDescriptor(target, contextIn.name) : {});
    var _, done = false;
    for (var i = decorators.length - 1; i >= 0; i--) {
        var context = {};
        for (var p in contextIn) context[p] = p === "access" ? {} : contextIn[p];
        for (var p in contextIn.access) context.access[p] = contextIn.access[p];
        context.addInitializer = function (f) { if (done) throw new TypeError("Cannot add initializers after decoration has completed"); extraInitializers.push(accept(f || null)); };
        var result = (0, decorators[i])(kind === "accessor" ? { get: descriptor.get, set: descriptor.set } : descriptor[key], context);
        if (kind === "accessor") {
            if (result === void 0) continue;
            if (result === null || typeof result !== "object") throw new TypeError("Object expected");
            if (_ = accept(result.get)) descriptor.get = _;
            if (_ = accept(result.set)) descriptor.set = _;
            if (_ = accept(result.init)) initializers.unshift(_);
        }
        else if (_ = accept(result)) {
            if (kind === "field") initializers.unshift(_);
            else descriptor[key] = _;
        }
    }
    if (target) Object.defineProperty(target, contextIn.name, descriptor);
    done = true;
};
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    function adopt(value) { return value instanceof P ? value : new P(function (resolve) { resolve(value); }); }
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : adopt(result.value).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
var __generator = (this && this.__generator) || function (thisArg, body) {
    var _ = { label: 0, sent: function() { if (t[0] & 1) throw t[1]; return t[1]; }, trys: [], ops: [] }, f, y, t, g = Object.create((typeof Iterator === "function" ? Iterator : Object).prototype);
    return g.next = verb(0), g["throw"] = verb(1), g["return"] = verb(2), typeof Symbol === "function" && (g[Symbol.iterator] = function() { return this; }), g;
    function verb(n) { return function (v) { return step([n, v]); }; }
    function step(op) {
        if (f) throw new TypeError("Generator is already executing.");
        while (g && (g = 0, op[0] && (_ = 0)), _) try {
            if (f = 1, y && (t = op[0] & 2 ? y["return"] : op[0] ? y["throw"] || ((t = y["return"]) && t.call(y), 0) : y.next) && !(t = t.call(y, op[1])).done) return t;
            if (y = 0, t) op = [op[0] & 2, t.value];
            switch (op[0]) {
                case 0: case 1: t = op; break;
                case 4: _.label++; return { value: op[1], done: false };
                case 5: _.label++; y = op[1]; op = [0]; continue;
                case 7: op = _.ops.pop(); _.trys.pop(); continue;
                default:
                    if (!(t = _.trys, t = t.length > 0 && t[t.length - 1]) && (op[0] === 6 || op[0] === 2)) { _ = 0; continue; }
                    if (op[0] === 3 && (!t || (op[1] > t[0] && op[1] < t[3]))) { _.label = op[1]; break; }
                    if (op[0] === 6 && _.label < t[1]) { _.label = t[1]; t = op; break; }
                    if (t && _.label < t[2]) { _.label = t[2]; _.ops.push(op); break; }
                    if (t[2]) _.ops.pop();
                    _.trys.pop(); continue;
            }
            op = body.call(thisArg, _);
        } catch (e) { op = [6, e]; y = 0; } finally { f = t = 0; }
        if (op[0] & 5) throw op[1]; return { value: op[0] ? op[1] : void 0, done: true };
    }
};
var __setFunctionName = (this && this.__setFunctionName) || function (f, name, prefix) {
    if (typeof name === "symbol") name = name.description ? "[".concat(name.description, "]") : "";
    return Object.defineProperty(f, "name", { configurable: true, value: prefix ? "".concat(prefix, " ", name) : name });
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.OrderController = void 0;
var common_1 = require("@nestjs/common");
var swagger_1 = require("@nestjs/swagger");
var roles_decorator_1 = require("@common/decorators/roles.decorator");
var OrderController = function () {
    var _classDecorators = [(0, swagger_1.ApiTags)('orders'), (0, common_1.Controller)('orders')];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var _instanceExtraInitializers = [];
    var _createOrder_decorators;
    var _findAll_decorators;
    var _findMyOrders_decorators;
    var _findCaptainOrders_decorators;
    var _getOrderStats_decorators;
    var _getAdminStats_decorators;
    var _findNearbyOrders_decorators;
    var _getMappingInfo_decorators;
    var _findOne_decorators;
    var _updateOrder_decorators;
    var _acceptOrder_decorators;
    var _cancelOrder_decorators;
    var _onTheWay_decorators;
    var _pickupOrder_decorators;
    var _startDelivery_decorators;
    var _deliverOrder_decorators;
    var OrderController = _classThis = /** @class */ (function () {
        function OrderController_1(orderService) {
            this.orderService = (__runInitializers(this, _instanceExtraInitializers), orderService);
        }
        OrderController_1.prototype.createOrder = function (createOrderDto, user) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.createOrder(createOrderDto, user.id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Order created successfully',
                                    data: order,
                                }];
                    }
                });
            });
        };
        OrderController_1.prototype.findAll = function (pagination, status, customerId, captainId) {
            return __awaiter(this, void 0, void 0, function () {
                var filters;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            filters = {};
                            if (status)
                                filters.status = status;
                            if (customerId)
                                filters.customerId = customerId;
                            if (captainId)
                                filters.captainId = captainId;
                            return [4 /*yield*/, this.orderService.findAllOrders(pagination, filters)];
                        case 1: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        OrderController_1.prototype.findMyOrders = function (user, pagination) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.findUserOrders(user.id, pagination)];
                        case 1: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        OrderController_1.prototype.findCaptainOrders = function (user, pagination, status) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.findByCaptainId(user.id, pagination, status ? { status: status } : undefined)];
                        case 1: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        OrderController_1.prototype.getOrderStats = function (user) {
            return __awaiter(this, void 0, void 0, function () {
                var _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            _a = {
                                success: true
                            };
                            return [4 /*yield*/, this.orderService.getOrderStats(user.id)];
                        case 1: return [2 /*return*/, (_a.data = _b.sent(),
                                _a)];
                    }
                });
            });
        };
        OrderController_1.prototype.getAdminStats = function () {
            return __awaiter(this, void 0, void 0, function () {
                var _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            _a = {
                                success: true
                            };
                            return [4 /*yield*/, this.orderService.getAdminStats()];
                        case 1: return [2 /*return*/, (_a.data = _b.sent(),
                                _a)];
                    }
                });
            });
        };
        OrderController_1.prototype.findNearbyOrders = function (user, pagination) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.findNearbyOrders(user.id, pagination)];
                        case 1: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        OrderController_1.prototype.getMappingInfo = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.findById(id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    data: {
                                        pickupAddress: order.pickupAddress,
                                        pickupCoordinates: {
                                            latitude: order.pickupLatitude,
                                            longitude: order.pickupLongitude,
                                        },
                                        deliveryAddress: order.deliveryAddress,
                                        deliveryCoordinates: {
                                            latitude: order.deliveryLatitude,
                                            longitude: order.deliveryLongitude,
                                        },
                                        mapsInstructions: order.mapsInstructions,
                                        distance: order.distance,
                                        duration: order.duration,
                                    },
                                }];
                    }
                });
            });
        };
        OrderController_1.prototype.findOne = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.findById(id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, { success: true, data: order }];
                    }
                });
            });
        };
        OrderController_1.prototype.updateOrder = function (id, updateOrderDto, user) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.updateOrderDetails(id, updateOrderDto, user.id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Order details updated successfully',
                                    data: order,
                                }];
                    }
                });
            });
        };
        OrderController_1.prototype.acceptOrder = function (id, user) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.assignOrderToCaptain(id, user.id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Order accepted successfully',
                                    data: order,
                                }];
                    }
                });
            });
        };
        OrderController_1.prototype.cancelOrder = function (id, body, user) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.cancelOrder(id, body.reason || 'Cancelled by user', user.id)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Order cancelled successfully' }];
                    }
                });
            });
        };
        OrderController_1.prototype.onTheWay = function (id, user) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.updateOrderStatus(id, 'on_the_way_to_pickup', user.id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, { success: true, message: 'On the way to pickup', data: order }];
                    }
                });
            });
        };
        OrderController_1.prototype.pickupOrder = function (id, user) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.updateOrderStatus(id, 'picked_up', user.id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, { success: true, message: 'Order picked up', data: order }];
                    }
                });
            });
        };
        OrderController_1.prototype.startDelivery = function (id, user) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.updateOrderStatus(id, 'in_delivery', user.id)];
                        case 1:
                            order = _a.sent();
                            return [2 /*return*/, { success: true, message: 'Delivery started', data: order }];
                    }
                });
            });
        };
        OrderController_1.prototype.deliverOrder = function (id, rateOrderDto, user) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderService.updateOrderStatus(id, 'delivered', user.id)];
                        case 1:
                            _a.sent();
                            return [4 /*yield*/, this.orderService.submitOrderRating(id, rateOrderDto.rating, rateOrderDto.review, user.id)];
                        case 2:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Order delivered successfully' }];
                    }
                });
            });
        };
        return OrderController_1;
    }());
    __setFunctionName(_classThis, "OrderController");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        _createOrder_decorators = [(0, common_1.Post)(), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Create a new order (customer)' })];
        _findAll_decorators = [(0, common_1.Get)(), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get all orders (admin only)' })];
        _findMyOrders_decorators = [(0, common_1.Get)('my-orders'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get customer orders' })];
        _findCaptainOrders_decorators = [(0, common_1.Get)('captain/orders'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get captain orders' })];
        _getOrderStats_decorators = [(0, common_1.Get)('stats'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get order statistics (customer)' })];
        _getAdminStats_decorators = [(0, common_1.Get)('admin/stats'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get admin order statistics' })];
        _findNearbyOrders_decorators = [(0, common_1.Get)('nearby'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Find nearby pending orders (captain)' })];
        _getMappingInfo_decorators = [(0, common_1.Get)('mapping-info/:id'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get mapping info for order' })];
        _findOne_decorators = [(0, common_1.Get)(':id'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get order by ID' })];
        _updateOrder_decorators = [(0, common_1.Patch)(':id/update'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Update order details (captain)' })];
        _acceptOrder_decorators = [(0, common_1.Patch)(':id/accept'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Accept order (captain)' })];
        _cancelOrder_decorators = [(0, common_1.Patch)(':id/cancel'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Cancel order' })];
        _onTheWay_decorators = [(0, common_1.Patch)(':id/on-the-way'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Mark as on the way to pickup (captain)' })];
        _pickupOrder_decorators = [(0, common_1.Patch)(':id/pickup'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Mark as picked up (captain)' })];
        _startDelivery_decorators = [(0, common_1.Patch)(':id/in-delivery'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Start delivery (captain)' })];
        _deliverOrder_decorators = [(0, common_1.Patch)(':id/delivered'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Mark as delivered (captain)' })];
        __esDecorate(_classThis, null, _createOrder_decorators, { kind: "method", name: "createOrder", static: false, private: false, access: { has: function (obj) { return "createOrder" in obj; }, get: function (obj) { return obj.createOrder; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findAll_decorators, { kind: "method", name: "findAll", static: false, private: false, access: { has: function (obj) { return "findAll" in obj; }, get: function (obj) { return obj.findAll; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findMyOrders_decorators, { kind: "method", name: "findMyOrders", static: false, private: false, access: { has: function (obj) { return "findMyOrders" in obj; }, get: function (obj) { return obj.findMyOrders; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findCaptainOrders_decorators, { kind: "method", name: "findCaptainOrders", static: false, private: false, access: { has: function (obj) { return "findCaptainOrders" in obj; }, get: function (obj) { return obj.findCaptainOrders; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getOrderStats_decorators, { kind: "method", name: "getOrderStats", static: false, private: false, access: { has: function (obj) { return "getOrderStats" in obj; }, get: function (obj) { return obj.getOrderStats; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getAdminStats_decorators, { kind: "method", name: "getAdminStats", static: false, private: false, access: { has: function (obj) { return "getAdminStats" in obj; }, get: function (obj) { return obj.getAdminStats; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findNearbyOrders_decorators, { kind: "method", name: "findNearbyOrders", static: false, private: false, access: { has: function (obj) { return "findNearbyOrders" in obj; }, get: function (obj) { return obj.findNearbyOrders; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getMappingInfo_decorators, { kind: "method", name: "getMappingInfo", static: false, private: false, access: { has: function (obj) { return "getMappingInfo" in obj; }, get: function (obj) { return obj.getMappingInfo; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findOne_decorators, { kind: "method", name: "findOne", static: false, private: false, access: { has: function (obj) { return "findOne" in obj; }, get: function (obj) { return obj.findOne; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _updateOrder_decorators, { kind: "method", name: "updateOrder", static: false, private: false, access: { has: function (obj) { return "updateOrder" in obj; }, get: function (obj) { return obj.updateOrder; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _acceptOrder_decorators, { kind: "method", name: "acceptOrder", static: false, private: false, access: { has: function (obj) { return "acceptOrder" in obj; }, get: function (obj) { return obj.acceptOrder; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _cancelOrder_decorators, { kind: "method", name: "cancelOrder", static: false, private: false, access: { has: function (obj) { return "cancelOrder" in obj; }, get: function (obj) { return obj.cancelOrder; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _onTheWay_decorators, { kind: "method", name: "onTheWay", static: false, private: false, access: { has: function (obj) { return "onTheWay" in obj; }, get: function (obj) { return obj.onTheWay; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _pickupOrder_decorators, { kind: "method", name: "pickupOrder", static: false, private: false, access: { has: function (obj) { return "pickupOrder" in obj; }, get: function (obj) { return obj.pickupOrder; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _startDelivery_decorators, { kind: "method", name: "startDelivery", static: false, private: false, access: { has: function (obj) { return "startDelivery" in obj; }, get: function (obj) { return obj.startDelivery; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _deliverOrder_decorators, { kind: "method", name: "deliverOrder", static: false, private: false, access: { has: function (obj) { return "deliverOrder" in obj; }, get: function (obj) { return obj.deliverOrder; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        OrderController = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return OrderController = _classThis;
}();
exports.OrderController = OrderController;
