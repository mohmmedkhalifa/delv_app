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
exports.SubscriptionService = void 0;
var common_1 = require("@nestjs/common");
var subscription_entity_1 = require("./subscription.entity");
var captain_entity_1 = require("@modules/captain/captain.entity");
var SubscriptionService = function () {
    var _classDecorators = [(0, common_1.Injectable)()];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var SubscriptionService = _classThis = /** @class */ (function () {
        function SubscriptionService_1(subscriptionRepository, captainRepository) {
            this.subscriptionRepository = subscriptionRepository;
            this.captainRepository = captainRepository;
            this.logger = new common_1.Logger(SubscriptionService.name);
        }
        SubscriptionService_1.prototype.createSubscription = function (createDto) {
            return __awaiter(this, void 0, void 0, function () {
                var captain, subscription;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainRepository.findOne({ where: { id: createDto.captainId } })];
                        case 1:
                            captain = _a.sent();
                            if (!captain) {
                                throw new common_1.NotFoundException('Captain not found');
                            }
                            subscription = this.subscriptionRepository.create(__assign(__assign({}, createDto), { paymentMethod: createDto.paymentMethod, status: subscription_entity_1.SubscriptionStatus.PENDING }));
                            return [4 /*yield*/, this.subscriptionRepository.save(subscription)];
                        case 2: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        SubscriptionService_1.prototype.reviewSubscription = function (subscriptionId, reviewedBy, reviewDto) {
            return __awaiter(this, void 0, void 0, function () {
                var subscription, captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.subscriptionRepository.findOne({
                                where: { id: subscriptionId },
                            })];
                        case 1:
                            subscription = _a.sent();
                            if (!subscription) {
                                throw new common_1.NotFoundException('Subscription not found');
                            }
                            if (subscription.status !== subscription_entity_1.SubscriptionStatus.PENDING) {
                                throw new common_1.BadRequestException('Subscription has already been reviewed');
                            }
                            return [4 /*yield*/, this.captainRepository.findOne({ where: { id: subscription.captainId } })];
                        case 2:
                            captain = _a.sent();
                            if (!captain) {
                                throw new common_1.NotFoundException('Captain not found');
                            }
                            subscription.reviewedBy = reviewedBy;
                            subscription.reviewedAt = new Date();
                            switch (reviewDto.decision) {
                                case 'approved':
                                    subscription.status = subscription_entity_1.SubscriptionStatus.APPROVED;
                                    subscription.reviewNote = reviewDto.reviewNote || null;
                                    captain.isSubscribed = true;
                                    captain.subscriptionExpiresAt = new Date(Date.now() + 30 * 24 * 60 * 60 * 1000);
                                    captain.available = true;
                                    captain.status = captain_entity_1.CaptainStatus.APPROVED;
                                    break;
                                case 'rejected':
                                    subscription.status = subscription_entity_1.SubscriptionStatus.REJECTED;
                                    subscription.reviewNote = reviewDto.reviewNote || null;
                                    break;
                                case 'pending_additional_info':
                                    subscription.status = subscription_entity_1.SubscriptionStatus.PENDING_ADDITIONAL_INFO;
                                    subscription.notes = reviewDto.additionalInfoRequested || null;
                                    break;
                                default:
                                    throw new common_1.BadRequestException('Invalid review decision');
                            }
                            return [4 /*yield*/, this.subscriptionRepository.save(subscription)];
                        case 3:
                            _a.sent();
                            return [4 /*yield*/, this.captainRepository.save(captain)];
                        case 4:
                            _a.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        SubscriptionService_1.prototype.getSubscriptionRequests = function (pagination, filters) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, subscriptions, total;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.subscriptionRepository.findAndCount({
                                    where: filters || {},
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                    relations: ['captain'],
                                })];
                        case 1:
                            _a = _c.sent(), subscriptions = _a[0], total = _a[1];
                            return [2 /*return*/, {
                                    data: subscriptions,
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
        SubscriptionService_1.prototype.getSubscriptionDetails = function (subscriptionId) {
            return __awaiter(this, void 0, void 0, function () {
                var subscription;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.subscriptionRepository.findOne({
                                where: { id: subscriptionId },
                                relations: ['captain'],
                            })];
                        case 1:
                            subscription = _a.sent();
                            if (!subscription) {
                                throw new common_1.NotFoundException('Subscription not found');
                            }
                            return [2 /*return*/, subscription];
                    }
                });
            });
        };
        SubscriptionService_1.prototype.getSubscriptionHistory = function (captainId, pagination) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, subscriptions, total;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.subscriptionRepository.findAndCount({
                                    where: { captainId: captainId },
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                })];
                        case 1:
                            _a = _c.sent(), subscriptions = _a[0], total = _a[1];
                            return [2 /*return*/, {
                                    data: subscriptions,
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
        SubscriptionService_1.prototype.checkSubscriptionStatus = function (captainId) {
            return __awaiter(this, void 0, void 0, function () {
                var captain, now, isExpired;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainRepository.findOne({ where: { id: captainId } })];
                        case 1:
                            captain = _a.sent();
                            if (!captain) {
                                throw new common_1.NotFoundException('Captain not found');
                            }
                            if (!captain.isSubscribed) {
                                return [2 /*return*/, { isSubscribed: false, needsRenewal: false }];
                            }
                            now = new Date();
                            isExpired = captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < now;
                            return [2 /*return*/, {
                                    isSubscribed: !isExpired,
                                    needsRenewal: !!isExpired,
                                    expiresAt: captain.subscriptionExpiresAt,
                                }];
                    }
                });
            });
        };
        SubscriptionService_1.prototype.hasActiveSubscription = function (captainId) {
            return __awaiter(this, void 0, void 0, function () {
                var captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainRepository.findOne({ where: { id: captainId } })];
                        case 1:
                            captain = _a.sent();
                            if (!captain || !captain.isSubscribed)
                                return [2 /*return*/, false];
                            return [2 /*return*/, !(captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < new Date())];
                    }
                });
            });
        };
        SubscriptionService_1.prototype.getStats = function () {
            return __awaiter(this, void 0, void 0, function () {
                var total, approved, pending, rejected, revenueResult;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.subscriptionRepository.count()];
                        case 1:
                            total = _a.sent();
                            return [4 /*yield*/, this.subscriptionRepository.count({ where: { status: subscription_entity_1.SubscriptionStatus.APPROVED } })];
                        case 2:
                            approved = _a.sent();
                            return [4 /*yield*/, this.subscriptionRepository.count({ where: { status: subscription_entity_1.SubscriptionStatus.PENDING } })];
                        case 3:
                            pending = _a.sent();
                            return [4 /*yield*/, this.subscriptionRepository.count({ where: { status: subscription_entity_1.SubscriptionStatus.REJECTED } })];
                        case 4:
                            rejected = _a.sent();
                            return [4 /*yield*/, this.subscriptionRepository
                                    .createQueryBuilder('sub')
                                    .where({ status: subscription_entity_1.SubscriptionStatus.APPROVED })
                                    .select('COALESCE(SUM(sub.amount), 0)', 'total')
                                    .getRawOne()];
                        case 5:
                            revenueResult = _a.sent();
                            return [2 /*return*/, {
                                    total: total,
                                    approved: approved,
                                    pending: pending,
                                    rejected: rejected,
                                    revenue: parseFloat(revenueResult.total) || 0,
                                }];
                    }
                });
            });
        };
        return SubscriptionService_1;
    }());
    __setFunctionName(_classThis, "SubscriptionService");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        SubscriptionService = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return SubscriptionService = _classThis;
}();
exports.SubscriptionService = SubscriptionService;
