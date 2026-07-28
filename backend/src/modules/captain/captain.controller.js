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
exports.CaptainController = void 0;
var common_1 = require("@nestjs/common");
var swagger_1 = require("@nestjs/swagger");
var roles_decorator_1 = require("@common/decorators/roles.decorator");
var public_decorator_1 = require("@common/decorators/public.decorator");
var CaptainController = function () {
    var _classDecorators = [(0, swagger_1.ApiTags)('captains'), (0, common_1.Controller)('captains')];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var _instanceExtraInitializers = [];
    var _register_decorators;
    var _login_decorators;
    var _subscriptionCheckout_decorators;
    var _submitSubscriptionPayment_decorators;
    var _getProfile_decorators;
    var _updateProfile_decorators;
    var _changePassword_decorators;
    var _findAll_decorators;
    var _getActive_decorators;
    var _getStats_decorators;
    var _findOne_decorators;
    var _approveCaptain_decorators;
    var _rejectCaptain_decorators;
    var _freezeCaptain_decorators;
    var _unfreezeCaptain_decorators;
    var _toggleAvailability_decorators;
    var CaptainController = _classThis = /** @class */ (function () {
        function CaptainController_1(captainService, subscriptionService, jwtService) {
            this.captainService = (__runInitializers(this, _instanceExtraInitializers), captainService);
            this.subscriptionService = subscriptionService;
            this.jwtService = jwtService;
        }
        CaptainController_1.prototype.register = function (createCaptainDto) {
            return __awaiter(this, void 0, void 0, function () {
                var captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.createCaptain(createCaptainDto)];
                        case 1:
                            captain = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Captain registered successfully. Please wait for admin approval.',
                                    data: this.captainService.sanitize(captain),
                                }];
                    }
                });
            });
        };
        CaptainController_1.prototype.login = function (credentials) {
            return __awaiter(this, void 0, void 0, function () {
                var captain, payload, token;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.validateCaptain(credentials.phone, credentials.password)];
                        case 1:
                            captain = _a.sent();
                            if (!captain) {
                                throw new common_1.UnauthorizedException('Invalid credentials');
                            }
                            if (captain.status !== 'approved') {
                                throw new common_1.UnauthorizedException('Your account is not approved. Please wait for admin approval.');
                            }
                            if (!captain.isSubscribed) {
                                throw new common_1.UnauthorizedException('Please subscribe to use your account. Send payment receipt to activate subscription.');
                            }
                            if (captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < new Date()) {
                                throw new common_1.UnauthorizedException('Your subscription has expired. Please renew your subscription.');
                            }
                            payload = {
                                sub: captain.id,
                                username: captain.fullName,
                                email: captain.email,
                                roles: ['captain'],
                                type: 'captain',
                                isActive: true,
                            };
                            token = this.jwtService.sign(payload);
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Login successful',
                                    data: {
                                        accessToken: token,
                                        captain: {
                                            id: captain.id,
                                            fullName: captain.fullName,
                                            phone: captain.phone,
                                            email: captain.email,
                                            vehicleType: captain.vehicleType,
                                            vehicleModel: captain.vehicleModel,
                                            rating: captain.rating,
                                            commissionRate: captain.commissionRate,
                                        },
                                    },
                                }];
                    }
                });
            });
        };
        CaptainController_1.prototype.subscriptionCheckout = function () {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    return [2 /*return*/, {
                            success: true,
                            message: 'Subscription checkout info',
                            data: {
                                amount: 10,
                                currency: 'ILS',
                                paymentMethods: ['Jawwal Pay', 'PalPay', 'Bank of Palestine'],
                            },
                        }];
                });
            });
        };
        CaptainController_1.prototype.submitSubscriptionPayment = function (user, paymentData) {
            return __awaiter(this, void 0, void 0, function () {
                var subscription;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.subscriptionService.createSubscription({
                                captainId: user.id,
                                paymentMethod: paymentData.paymentMethod,
                                amount: paymentData.amount,
                                paymentProofImage: paymentData.receiptImage,
                                senderName: paymentData.senderName,
                                transactionDate: paymentData.transactionDate,
                            })];
                        case 1:
                            subscription = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Subscription payment submitted successfully. Awaiting admin review.',
                                    data: subscription,
                                }];
                    }
                });
            });
        };
        CaptainController_1.prototype.getProfile = function (user) {
            return __awaiter(this, void 0, void 0, function () {
                var captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.findById(user.id)];
                        case 1:
                            captain = _a.sent();
                            return [2 /*return*/, { success: true, data: this.captainService.sanitize(captain) }];
                    }
                });
            });
        };
        CaptainController_1.prototype.updateProfile = function (user, updateDto) {
            return __awaiter(this, void 0, void 0, function () {
                var captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.updateProfile(user.id, updateDto)];
                        case 1:
                            captain = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Profile updated successfully',
                                    data: this.captainService.sanitize(captain),
                                }];
                    }
                });
            });
        };
        CaptainController_1.prototype.changePassword = function (user, changePasswordDto) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.changePassword(user.id, changePasswordDto.oldPassword, changePasswordDto.newPassword)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Password changed successfully' }];
                    }
                });
            });
        };
        CaptainController_1.prototype.findAll = function (pagination, status, vehicleType, available) {
            return __awaiter(this, void 0, void 0, function () {
                var filters;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            filters = {};
                            if (status)
                                filters.status = status;
                            if (vehicleType)
                                filters.vehicleType = vehicleType;
                            if (available !== undefined)
                                filters.available = available === 'true';
                            return [4 /*yield*/, this.captainService.getAllCaptainsPaginated(pagination, filters)];
                        case 1: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        CaptainController_1.prototype.getActive = function () {
            return __awaiter(this, void 0, void 0, function () {
                var captains;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.getActiveCaptains()];
                        case 1:
                            captains = _a.sent();
                            return [2 /*return*/, { success: true, data: captains }];
                    }
                });
            });
        };
        CaptainController_1.prototype.getStats = function (user) {
            return __awaiter(this, void 0, void 0, function () {
                var _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            _a = { success: true };
                            return [4 /*yield*/, this.captainService.getCaptainStats(user.id)];
                        case 1: return [2 /*return*/, (_a.data = _b.sent(), _a)];
                    }
                });
            });
        };
        CaptainController_1.prototype.findOne = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                var captain;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.findById(id)];
                        case 1:
                            captain = _a.sent();
                            return [2 /*return*/, { success: true, data: this.captainService.sanitize(captain) }];
                    }
                });
            });
        };
        CaptainController_1.prototype.approveCaptain = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.approveCaptain(id)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Captain approved successfully' }];
                    }
                });
            });
        };
        CaptainController_1.prototype.rejectCaptain = function (id, body) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.rejectCaptain(id, body.reason)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Captain rejected successfully' }];
                    }
                });
            });
        };
        CaptainController_1.prototype.freezeCaptain = function (id, freezeDto) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.freezeCaptain(id, freezeDto.reason, freezeDto.duration)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Captain frozen successfully' }];
                    }
                });
            });
        };
        CaptainController_1.prototype.unfreezeCaptain = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.captainService.unfreezeCaptain(id)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Captain unfrozen successfully' }];
                    }
                });
            });
        };
        CaptainController_1.prototype.toggleAvailability = function (user, id) {
            return __awaiter(this, void 0, void 0, function () {
                var _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            if (user.id !== id && !((_a = user.roles) === null || _a === void 0 ? void 0 : _a.includes('administrator'))) {
                                throw new common_1.BadRequestException('You can only toggle your own availability');
                            }
                            return [4 /*yield*/, this.captainService.toggleAvailability(id)];
                        case 1:
                            _b.sent();
                            return [2 /*return*/, { success: true, message: 'Availability updated successfully' }];
                    }
                });
            });
        };
        return CaptainController_1;
    }());
    __setFunctionName(_classThis, "CaptainController");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        _register_decorators = [(0, public_decorator_1.Public)(), (0, common_1.Post)('register'), (0, swagger_1.ApiOperation)({ summary: 'Register a new captain' })];
        _login_decorators = [(0, public_decorator_1.Public)(), (0, common_1.Post)('login'), (0, swagger_1.ApiOperation)({ summary: 'Captain login' })];
        _subscriptionCheckout_decorators = [(0, common_1.Post)('subscription/checkout'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get subscription checkout info' })];
        _submitSubscriptionPayment_decorators = [(0, common_1.Post)('subscription/complete'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Submit subscription payment receipt' })];
        _getProfile_decorators = [(0, common_1.Get)('me'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get current captain profile' })];
        _updateProfile_decorators = [(0, common_1.Patch)('me'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Update current captain profile' })];
        _changePassword_decorators = [(0, common_1.Post)('change-password'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Change captain password' })];
        _findAll_decorators = [(0, common_1.Get)(), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get all captains (admin only)' })];
        _getActive_decorators = [(0, common_1.Get)('active'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('customer', 'administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get active available captains' })];
        _getStats_decorators = [(0, common_1.Get)('stats'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get captain stats' })];
        _findOne_decorators = [(0, common_1.Get)(':id'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get captain by ID' })];
        _approveCaptain_decorators = [(0, common_1.Patch)(':id/approve'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Approve captain (admin only)' })];
        _rejectCaptain_decorators = [(0, common_1.Patch)(':id/reject'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Reject captain (admin only)' })];
        _freezeCaptain_decorators = [(0, common_1.Patch)(':id/freeze'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Freeze captain (admin only)' })];
        _unfreezeCaptain_decorators = [(0, common_1.Patch)(':id/unfreeze'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Unfreeze captain (admin only)' })];
        _toggleAvailability_decorators = [(0, common_1.Patch)(':id/availability'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Toggle captain availability' })];
        __esDecorate(_classThis, null, _register_decorators, { kind: "method", name: "register", static: false, private: false, access: { has: function (obj) { return "register" in obj; }, get: function (obj) { return obj.register; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _login_decorators, { kind: "method", name: "login", static: false, private: false, access: { has: function (obj) { return "login" in obj; }, get: function (obj) { return obj.login; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _subscriptionCheckout_decorators, { kind: "method", name: "subscriptionCheckout", static: false, private: false, access: { has: function (obj) { return "subscriptionCheckout" in obj; }, get: function (obj) { return obj.subscriptionCheckout; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _submitSubscriptionPayment_decorators, { kind: "method", name: "submitSubscriptionPayment", static: false, private: false, access: { has: function (obj) { return "submitSubscriptionPayment" in obj; }, get: function (obj) { return obj.submitSubscriptionPayment; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getProfile_decorators, { kind: "method", name: "getProfile", static: false, private: false, access: { has: function (obj) { return "getProfile" in obj; }, get: function (obj) { return obj.getProfile; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _updateProfile_decorators, { kind: "method", name: "updateProfile", static: false, private: false, access: { has: function (obj) { return "updateProfile" in obj; }, get: function (obj) { return obj.updateProfile; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _changePassword_decorators, { kind: "method", name: "changePassword", static: false, private: false, access: { has: function (obj) { return "changePassword" in obj; }, get: function (obj) { return obj.changePassword; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findAll_decorators, { kind: "method", name: "findAll", static: false, private: false, access: { has: function (obj) { return "findAll" in obj; }, get: function (obj) { return obj.findAll; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getActive_decorators, { kind: "method", name: "getActive", static: false, private: false, access: { has: function (obj) { return "getActive" in obj; }, get: function (obj) { return obj.getActive; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getStats_decorators, { kind: "method", name: "getStats", static: false, private: false, access: { has: function (obj) { return "getStats" in obj; }, get: function (obj) { return obj.getStats; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findOne_decorators, { kind: "method", name: "findOne", static: false, private: false, access: { has: function (obj) { return "findOne" in obj; }, get: function (obj) { return obj.findOne; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _approveCaptain_decorators, { kind: "method", name: "approveCaptain", static: false, private: false, access: { has: function (obj) { return "approveCaptain" in obj; }, get: function (obj) { return obj.approveCaptain; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _rejectCaptain_decorators, { kind: "method", name: "rejectCaptain", static: false, private: false, access: { has: function (obj) { return "rejectCaptain" in obj; }, get: function (obj) { return obj.rejectCaptain; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _freezeCaptain_decorators, { kind: "method", name: "freezeCaptain", static: false, private: false, access: { has: function (obj) { return "freezeCaptain" in obj; }, get: function (obj) { return obj.freezeCaptain; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _unfreezeCaptain_decorators, { kind: "method", name: "unfreezeCaptain", static: false, private: false, access: { has: function (obj) { return "unfreezeCaptain" in obj; }, get: function (obj) { return obj.unfreezeCaptain; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _toggleAvailability_decorators, { kind: "method", name: "toggleAvailability", static: false, private: false, access: { has: function (obj) { return "toggleAvailability" in obj; }, get: function (obj) { return obj.toggleAvailability; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        CaptainController = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return CaptainController = _classThis;
}();
exports.CaptainController = CaptainController;
