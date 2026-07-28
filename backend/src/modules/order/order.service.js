"use strict";
var __assign = (this && this.__assign) || function () {
    __assign = Object.assign || function(t) {
        for (var s, i = 1, n = arguments.length; i < n; i++) {
            s = arguments[i];
            for (var p in s) if (Object.prototype.hasOwnProperty.call(s, p))
                t[p] = s[p];
        }
        return t;
    };
    return __assign.apply(this, arguments);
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
var __runInitializers = (this && this.__runInitializers) || function (thisArg, initializers, value) {
    var useValue = arguments.length > 2;
    for (var i = 0; i < initializers.length; i++) {
        value = useValue ? initializers[i].call(thisArg, value) : initializers[i].call(thisArg);
    }
    return useValue ? value : void 0;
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
exports.OrderService = void 0;
var common_1 = require("@nestjs/common");
var order_entity_1 = require("./order.entity");
var captain_entity_1 = require("@modules/captain/captain.entity");
var geolib = require("geolib");
var OrderService = function () {
    var _classDecorators = [(0, common_1.Injectable)()];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var OrderService = _classThis = /** @class */ (function () {
        function OrderService_1(orderRepository, captainRepository) {
            this.orderRepository = orderRepository;
            this.captainRepository = captainRepository;
            this.logger = new common_1.Logger(OrderService.name);
        }
        OrderService_1.prototype.createOrder = function (createDto, customerId) {
            return __awaiter(this, void 0, void 0, function () {
                var order, distanceResult;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            order = this.orderRepository.create(__assign(__assign({}, createDto), { customerId: customerId, status: order_entity_1.OrderStatus.PENDING }));
                            return [4 /*yield*/, this.calculateDistance(createDto.pickupLatitude, createDto.pickupLongitude, createDto.deliveryLatitude, createDto.deliveryLongitude)];
                        case 1:
                            distanceResult = _a.sent();
                            if (distanceResult) {
                                order.distance = distanceResult.distance;
                                order.duration = distanceResult.duration;
                            }
                            return [4 /*yield*/, this.orderRepository.save(order)];
                        case 2: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        OrderService_1.prototype.calculateDistance = function (lat1, lon1, lat2, lon2) {
            return __awaiter(this, void 0, void 0, function () {
                var distance, duration;
                return __generator(this, function (_a) {
                    try {
                        distance = geolib.getDistance({ latitude: Number(lat1), longitude: Number(lon1) }, { latitude: Number(lat2), longitude: Number(lon2) });
                        duration = Math.ceil(distance / 1000 / 5) * 15;
                        return [2 /*return*/, { distance: distance / 1000, duration: duration }];
                    }
                    catch (_b) {
                        return [2 /*return*/, { distance: 0, duration: 0 }];
                    }
                    return [2 /*return*/];
                });
            });
        };
        OrderService_1.prototype.findById = function (orderId) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderRepository.findOne({
                                where: { id: orderId },
                                relations: ['customer', 'captain'],
                            })];
                        case 1:
                            order = _a.sent();
                            if (!order) {
                                throw new common_1.NotFoundException("Order with ID ".concat(orderId, " not found"));
                            }
                            return [2 /*return*/, order];
                    }
                });
            });
        };
        OrderService_1.prototype.assignOrderToCaptain = function (orderId, captainId) {
            return __awaiter(this, void 0, void 0, function () {
                var order, captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(orderId)];
                        case 1:
                            order = _a.sent();
                            return [4 /*yield*/, this.captainRepository.findOne({ where: { id: captainId } })];
                        case 2:
                            captain = _a.sent();
                            if (!captain) {
                                throw new common_1.NotFoundException('Captain not found');
                            }
                            if (order.status !== order_entity_1.OrderStatus.PENDING) {
                                throw new common_1.BadRequestException('Order is not pending');
                            }
                            if (!captain.isSubscribed) {
                                throw new common_1.BadRequestException('Captain is not subscribed');
                            }
                            if (captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < new Date()) {
                                throw new common_1.BadRequestException('Captain subscription has expired');
                            }
                            if (!captain.available || captain.status !== captain_entity_1.CaptainStatus.APPROVED) {
                                throw new common_1.BadRequestException('Captain is not available');
                            }
                            order.captainId = captainId;
                            order.status = order_entity_1.OrderStatus.ACCEPTED;
                            order.pickupEstimatedTime = new Date(Date.now() + 15 * 60 * 1000);
                            order.deliveryEstimatedTime = new Date(Date.now() + (30 + Number(order.duration)) * 60 * 1000);
                            captain.available = false;
                            captain.status = captain_entity_1.CaptainStatus.BUSY;
                            return [4 /*yield*/, this.captainRepository.save(captain)];
                        case 3:
                            _a.sent();
                            return [4 /*yield*/, this.orderRepository.save(order)];
                        case 4: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        OrderService_1.prototype.updateOrderStatus = function (orderId, status, userId) {
            return __awaiter(this, void 0, void 0, function () {
                var order, validTransitions, allowed, captain, captain;
                var _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0: return [4 /*yield*/, this.findById(orderId)];
                        case 1:
                            order = _b.sent();
                            validTransitions = (_a = {},
                                _a[order_entity_1.OrderStatus.PENDING] = [order_entity_1.OrderStatus.ACCEPTED, order_entity_1.OrderStatus.CANCELLED],
                                _a[order_entity_1.OrderStatus.ACCEPTED] = [order_entity_1.OrderStatus.ON_THE_WAY_TO_PICKUP, order_entity_1.OrderStatus.CANCELLED],
                                _a[order_entity_1.OrderStatus.ON_THE_WAY_TO_PICKUP] = [order_entity_1.OrderStatus.PICKED_UP, order_entity_1.OrderStatus.CANCELLED],
                                _a[order_entity_1.OrderStatus.PICKED_UP] = [order_entity_1.OrderStatus.IN_DELIVERY],
                                _a[order_entity_1.OrderStatus.IN_DELIVERY] = [order_entity_1.OrderStatus.DELIVERED],
                                _a[order_entity_1.OrderStatus.DELIVERED] = [],
                                _a[order_entity_1.OrderStatus.CANCELLED] = [],
                                _a);
                            allowed = validTransitions[order.status] || [];
                            if (!allowed.includes(status)) {
                                throw new common_1.BadRequestException("Cannot transition from ".concat(order.status, " to ").concat(status));
                            }
                            if (order.captainId && order.captainId !== userId && status !== order_entity_1.OrderStatus.CANCELLED) {
                                throw new common_1.BadRequestException('Only the assigned captain can update this order');
                            }
                            order.status = status;
                            if (!(status === order_entity_1.OrderStatus.DELIVERED && order.captainId)) return [3 /*break*/, 4];
                            return [4 /*yield*/, this.captainRepository.findOne({ where: { id: order.captainId } })];
                        case 2:
                            captain = _b.sent();
                            if (!captain) return [3 /*break*/, 4];
                            captain.available = true;
                            captain.status = captain_entity_1.CaptainStatus.APPROVED;
                            captain.completedOrders += 1;
                            return [4 /*yield*/, this.captainRepository.save(captain)];
                        case 3:
                            _b.sent();
                            _b.label = 4;
                        case 4:
                            if (!(status === order_entity_1.OrderStatus.CANCELLED)) return [3 /*break*/, 7];
                            order.cancelledBy = userId;
                            if (!order.captainId) return [3 /*break*/, 7];
                            return [4 /*yield*/, this.captainRepository.findOne({ where: { id: order.captainId } })];
                        case 5:
                            captain = _b.sent();
                            if (!captain) return [3 /*break*/, 7];
                            captain.available = true;
                            captain.status = captain_entity_1.CaptainStatus.APPROVED;
                            return [4 /*yield*/, this.captainRepository.save(captain)];
                        case 6:
                            _b.sent();
                            _b.label = 7;
                        case 7: return [4 /*yield*/, this.orderRepository.save(order)];
                        case 8: return [2 /*return*/, _b.sent()];
                    }
                });
            });
        };
        OrderService_1.prototype.cancelOrder = function (orderId, reason, userId) {
            return __awaiter(this, void 0, void 0, function () {
                var order, captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(orderId)];
                        case 1:
                            order = _a.sent();
                            if (order.customerId !== userId && order.captainId !== userId) {
                                throw new common_1.BadRequestException('Not your order');
                            }
                            if (order.status === order_entity_1.OrderStatus.DELIVERED || order.status === order_entity_1.OrderStatus.CANCELLED) {
                                throw new common_1.BadRequestException('Cannot cancel this order');
                            }
                            order.status = order_entity_1.OrderStatus.CANCELLED;
                            order.cancelReason = reason;
                            order.cancelledBy = userId;
                            if (!order.captainId) return [3 /*break*/, 4];
                            return [4 /*yield*/, this.captainRepository.findOne({ where: { id: order.captainId } })];
                        case 2:
                            captain = _a.sent();
                            if (!captain) return [3 /*break*/, 4];
                            captain.available = true;
                            captain.status = captain_entity_1.CaptainStatus.APPROVED;
                            return [4 /*yield*/, this.captainRepository.save(captain)];
                        case 3:
                            _a.sent();
                            _a.label = 4;
                        case 4: return [4 /*yield*/, this.orderRepository.save(order)];
                        case 5:
                            _a.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        OrderService_1.prototype.updateOrderDetails = function (orderId, updateDto, userId) {
            return __awaiter(this, void 0, void 0, function () {
                var order;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(orderId)];
                        case 1:
                            order = _a.sent();
                            if (order.captainId !== userId) {
                                throw new common_1.BadRequestException('Only the assigned captain can update order details');
                            }
                            Object.assign(order, updateDto);
                            return [4 /*yield*/, this.orderRepository.save(order)];
                        case 2: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        OrderService_1.prototype.submitOrderRating = function (orderId, rating, review, customerId) {
            return __awaiter(this, void 0, void 0, function () {
                var order, captain, totalRated, currentAvg;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(orderId)];
                        case 1:
                            order = _a.sent();
                            if (order.customerId !== customerId) {
                                throw new common_1.BadRequestException('Not your order');
                            }
                            if (order.status !== order_entity_1.OrderStatus.DELIVERED) {
                                throw new common_1.BadRequestException('Can only rate delivered orders');
                            }
                            order.rating = rating;
                            order.review = review || null;
                            order.reviewedAt = new Date();
                            return [4 /*yield*/, this.orderRepository.save(order)];
                        case 2:
                            _a.sent();
                            if (!order.captainId) return [3 /*break*/, 5];
                            return [4 /*yield*/, this.captainRepository.findOne({ where: { id: order.captainId } })];
                        case 3:
                            captain = _a.sent();
                            if (!captain) return [3 /*break*/, 5];
                            totalRated = captain.completedOrders || 1;
                            currentAvg = Number(captain.averageRating) || 5.0;
                            captain.averageRating = ((currentAvg * (totalRated - 1)) + rating) / totalRated;
                            captain.rating = rating;
                            if (Number(captain.averageRating) <= 2.0 && captain.completedOrders >= 5) {
                                captain.status = captain_entity_1.CaptainStatus.FROZEN;
                                captain.frozenReason = 'Low average rating';
                            }
                            return [4 /*yield*/, this.captainRepository.save(captain)];
                        case 4:
                            _a.sent();
                            _a.label = 5;
                        case 5: return [2 /*return*/];
                    }
                });
            });
        };
        OrderService_1.prototype.getOrderStats = function (userId) {
            return __awaiter(this, void 0, void 0, function () {
                var orders, stats, totalRevenue;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderRepository.find({
                                where: { customerId: userId },
                                select: ['id', 'status', 'createdAt', 'rating', 'totalPrice', 'deliveryFee'],
                            })];
                        case 1:
                            orders = _a.sent();
                            stats = orders.reduce(function (acc, order) {
                                if (order.status === order_entity_1.OrderStatus.PENDING || order.status === order_entity_1.OrderStatus.ACCEPTED)
                                    acc.pending++;
                                else if (order.status === order_entity_1.OrderStatus.DELIVERED)
                                    acc.completed++;
                                else if (order.status === order_entity_1.OrderStatus.CANCELLED)
                                    acc.cancelled++;
                                else
                                    acc.onTheWay++;
                                acc.total++;
                                return acc;
                            }, { total: 0, pending: 0, completed: 0, cancelled: 0, onTheWay: 0 });
                            totalRevenue = orders
                                .filter(function (o) { return o.status === order_entity_1.OrderStatus.DELIVERED; })
                                .reduce(function (sum, o) { return sum + Number(o.totalPrice); }, 0);
                            return [2 /*return*/, __assign(__assign({}, stats), { totalRevenue: totalRevenue })];
                    }
                });
            });
        };
        OrderService_1.prototype.findAllOrders = function (pagination, filters) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, orders, total;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.orderRepository.findAndCount({
                                    where: filters || {},
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                    relations: ['customer', 'captain'],
                                })];
                        case 1:
                            _a = _c.sent(), orders = _a[0], total = _a[1];
                            return [2 /*return*/, {
                                    data: orders,
                                    meta: {
                                        total: total,
                                        page: page,
                                        limit: limit,
                                        totalPages: Math.ceil(total / limit),
                                        hasMore: page < Math.ceil(total / limit),
                                    },
                                }];
                    }
                });
            });
        };
        OrderService_1.prototype.findUserOrders = function (userId, pagination) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, orders, total;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.orderRepository.findAndCount({
                                    where: { customerId: userId },
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                    relations: ['captain'],
                                })];
                        case 1:
                            _a = _c.sent(), orders = _a[0], total = _a[1];
                            return [2 /*return*/, {
                                    data: orders,
                                    meta: {
                                        total: total,
                                        page: page,
                                        limit: limit,
                                        totalPages: Math.ceil(total / limit),
                                        hasMore: page < Math.ceil(total / limit),
                                    },
                                }];
                    }
                });
            });
        };
        OrderService_1.prototype.findByCaptainId = function (captainId, pagination, filters) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, orders, total;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.orderRepository.findAndCount({
                                    where: __assign({ captainId: captainId }, (filters || {})),
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                    relations: ['customer'],
                                })];
                        case 1:
                            _a = _c.sent(), orders = _a[0], total = _a[1];
                            return [2 /*return*/, {
                                    data: orders,
                                    meta: {
                                        total: total,
                                        page: page,
                                        limit: limit,
                                        totalPages: Math.ceil(total / limit),
                                        hasMore: page < Math.ceil(total / limit),
                                    },
                                }];
                    }
                });
            });
        };
        OrderService_1.prototype.getAdminStats = function () {
            return __awaiter(this, void 0, void 0, function () {
                var total, pending, accepted, onTheWay, delivered, cancelled, pickedUp, revenueResult;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.orderRepository.count()];
                        case 1:
                            total = _a.sent();
                            return [4 /*yield*/, this.orderRepository.count({ where: { status: order_entity_1.OrderStatus.PENDING } })];
                        case 2:
                            pending = _a.sent();
                            return [4 /*yield*/, this.orderRepository.count({ where: { status: order_entity_1.OrderStatus.ACCEPTED } })];
                        case 3:
                            accepted = _a.sent();
                            return [4 /*yield*/, this.orderRepository.count({ where: { status: order_entity_1.OrderStatus.IN_DELIVERY } })];
                        case 4:
                            onTheWay = _a.sent();
                            return [4 /*yield*/, this.orderRepository.count({ where: { status: order_entity_1.OrderStatus.DELIVERED } })];
                        case 5:
                            delivered = _a.sent();
                            return [4 /*yield*/, this.orderRepository.count({ where: { status: order_entity_1.OrderStatus.CANCELLED } })];
                        case 6:
                            cancelled = _a.sent();
                            return [4 /*yield*/, this.orderRepository.count({ where: { status: order_entity_1.OrderStatus.PICKED_UP } })];
                        case 7:
                            pickedUp = _a.sent();
                            return [4 /*yield*/, this.orderRepository
                                    .createQueryBuilder('order')
                                    .where({ status: order_entity_1.OrderStatus.DELIVERED })
                                    .select('COALESCE(SUM(order.totalPrice), 0)', 'total')
                                    .getRawOne()];
                        case 8:
                            revenueResult = _a.sent();
                            return [2 /*return*/, {
                                    totalOrders: total,
                                    pending: pending,
                                    accepted: accepted,
                                    onTheWay: onTheWay,
                                    delivered: delivered,
                                    cancelled: cancelled,
                                    pickedUp: pickedUp,
                                    totalRevenue: parseFloat(revenueResult.total) || 0,
                                }];
                    }
                });
            });
        };
        OrderService_1.prototype.findNearbyOrders = function (captainId, pagination) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, captain, _a, orders, total, ordersWithDistance;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit;
                            return [4 /*yield*/, this.captainRepository.findOne({ where: { id: captainId } })];
                        case 1:
                            captain = _b.sent();
                            if (!captain) {
                                throw new common_1.NotFoundException('Captain not found');
                            }
                            return [4 /*yield*/, this.orderRepository.findAndCount({
                                    where: { status: order_entity_1.OrderStatus.PENDING, captainId: null },
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: { createdAt: 'DESC' },
                                    relations: ['customer'],
                                })];
                        case 2:
                            _a = _b.sent(), orders = _a[0], total = _a[1];
                            ordersWithDistance = orders.map(function (order) {
                                var distance = geolib.getDistance({ latitude: Number(captain.latitude), longitude: Number(captain.longitude) }, { latitude: Number(order.pickupLatitude), longitude: Number(order.pickupLongitude) });
                                return __assign(__assign({}, order), { distance: distance / 1000 });
                            });
                            ordersWithDistance.sort(function (a, b) { return a.distance - b.distance; });
                            return [2 /*return*/, {
                                    data: ordersWithDistance,
                                    meta: {
                                        total: total,
                                        page: page,
                                        limit: limit,
                                        totalPages: Math.ceil(total / limit),
                                        hasMore: page < Math.ceil(total / limit),
                                    },
                                }];
                    }
                });
            });
        };
        return OrderService_1;
    }());
    __setFunctionName(_classThis, "OrderService");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        OrderService = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return OrderService = _classThis;
}();
exports.OrderService = OrderService;
