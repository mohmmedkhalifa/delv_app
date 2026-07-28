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
exports.UserController = void 0;
var common_1 = require("@nestjs/common");
var swagger_1 = require("@nestjs/swagger");
var roles_decorator_1 = require("@common/decorators/roles.decorator");
var public_decorator_1 = require("@common/decorators/public.decorator");
var UserController = function () {
    var _classDecorators = [(0, swagger_1.ApiTags)('users'), (0, common_1.Controller)('users')];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var _instanceExtraInitializers = [];
    var _register_decorators;
    var _login_decorators;
    var _getProfile_decorators;
    var _updateProfile_decorators;
    var _changePassword_decorators;
    var _findAll_decorators;
    var _findOne_decorators;
    var _freezeUser_decorators;
    var _unfreezeUser_decorators;
    var _updateUserStatus_decorators;
    var _submitAppeal_decorators;
    var UserController = _classThis = /** @class */ (function () {
        function UserController_1(userService, jwtService) {
            this.userService = (__runInitializers(this, _instanceExtraInitializers), userService);
            this.jwtService = jwtService;
        }
        UserController_1.prototype.register = function (createUserDto) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.register(createUserDto)];
                        case 1:
                            user = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'User registered successfully. Please wait for admin approval.',
                                    data: this.userService.sanitize(user),
                                }];
                    }
                });
            });
        };
        UserController_1.prototype.login = function (credentials) {
            return __awaiter(this, void 0, void 0, function () {
                var user, payload, token;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.validateUser(credentials.phone, credentials.password)];
                        case 1:
                            user = _a.sent();
                            if (!user) {
                                throw new common_1.UnauthorizedException('Invalid credentials');
                            }
                            if (user.status !== 'active') {
                                throw new common_1.UnauthorizedException('Your account is not active. Please wait for approval or contact support.');
                            }
                            payload = {
                                sub: user.id,
                                username: user.fullName,
                                email: user.email,
                                roles: [user.role],
                                type: 'customer',
                                isActive: true,
                            };
                            token = this.jwtService.sign(payload);
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Login successful',
                                    data: {
                                        accessToken: token,
                                        user: {
                                            id: user.id,
                                            fullName: user.fullName,
                                            phone: user.phone,
                                            email: user.email,
                                            role: user.role,
                                            rating: user.rating,
                                        },
                                    },
                                }];
                    }
                });
            });
        };
        UserController_1.prototype.getProfile = function (user) {
            return __awaiter(this, void 0, void 0, function () {
                var profile;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.findById(user.id)];
                        case 1:
                            profile = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    data: this.userService.sanitize(profile),
                                }];
                    }
                });
            });
        };
        UserController_1.prototype.updateProfile = function (user, updateDto) {
            return __awaiter(this, void 0, void 0, function () {
                var updated;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.updateProfile(user.id, updateDto)];
                        case 1:
                            updated = _a.sent();
                            return [2 /*return*/, {
                                    success: true,
                                    message: 'Profile updated successfully',
                                    data: this.userService.sanitize(updated),
                                }];
                    }
                });
            });
        };
        UserController_1.prototype.changePassword = function (user, changePasswordDto) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.changePassword(user.id, changePasswordDto.oldPassword, changePasswordDto.newPassword)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'Password changed successfully' }];
                    }
                });
            });
        };
        UserController_1.prototype.findAll = function (pagination, status, role) {
            return __awaiter(this, void 0, void 0, function () {
                var filters;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            filters = {};
                            if (status)
                                filters.status = status;
                            if (role)
                                filters.role = role;
                            return [4 /*yield*/, this.userService.findAllPaginated(pagination, filters)];
                        case 1: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        UserController_1.prototype.findOne = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.findById(id)];
                        case 1:
                            user = _a.sent();
                            return [2 /*return*/, { success: true, data: this.userService.sanitize(user) }];
                    }
                });
            });
        };
        UserController_1.prototype.freezeUser = function (id, freezeDto) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.freezeUser(id, freezeDto.reason, freezeDto.duration)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'User frozen successfully' }];
                    }
                });
            });
        };
        UserController_1.prototype.unfreezeUser = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.unfreezeUser(id)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'User unfrozen successfully' }];
                    }
                });
            });
        };
        UserController_1.prototype.updateUserStatus = function (id, statusDto) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userService.updateStatus(id, statusDto.status)];
                        case 1:
                            _a.sent();
                            return [2 /*return*/, { success: true, message: 'User status updated successfully' }];
                    }
                });
            });
        };
        UserController_1.prototype.submitAppeal = function (user, id, appealDto) {
            return __awaiter(this, void 0, void 0, function () {
                var u;
                var _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            if (user.id !== id && !((_a = user.roles) === null || _a === void 0 ? void 0 : _a.includes('administrator'))) {
                                throw new common_1.BadRequestException('You can only appeal for your own account');
                            }
                            return [4 /*yield*/, this.userService.findById(id)];
                        case 1:
                            u = _b.sent();
                            u.hasAppealed = true;
                            u.appealReason = appealDto.reason;
                            return [4 /*yield*/, this.userService.updateProfile(id, { hasAppealed: true, appealReason: appealDto.reason })];
                        case 2:
                            _b.sent();
                            return [2 /*return*/, { success: true, message: 'Appeal submitted successfully. Admin will review your request.' }];
                    }
                });
            });
        };
        return UserController_1;
    }());
    __setFunctionName(_classThis, "UserController");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        _register_decorators = [(0, public_decorator_1.Public)(), (0, common_1.Post)('register'), (0, swagger_1.ApiOperation)({ summary: 'Register a new customer' })];
        _login_decorators = [(0, public_decorator_1.Public)(), (0, common_1.Post)('login'), (0, swagger_1.ApiOperation)({ summary: 'User login' })];
        _getProfile_decorators = [(0, common_1.Get)('me'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Get current user profile' })];
        _updateProfile_decorators = [(0, common_1.Patch)('me'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Update current user profile' })];
        _changePassword_decorators = [(0, common_1.Post)('change-password'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Change user password' })];
        _findAll_decorators = [(0, common_1.Get)(), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get all users (admin only)' })];
        _findOne_decorators = [(0, common_1.Get)(':id'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Get user by ID' })];
        _freezeUser_decorators = [(0, common_1.Patch)(':id/freeze'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Freeze user account (admin only)' })];
        _unfreezeUser_decorators = [(0, common_1.Patch)(':id/unfreeze'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Unfreeze user account (admin only)' })];
        _updateUserStatus_decorators = [(0, common_1.Patch)(':id/status'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator'), (0, swagger_1.ApiOperation)({ summary: 'Update user status (admin only)' })];
        _submitAppeal_decorators = [(0, common_1.Post)(':id/appeal'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, swagger_1.ApiOperation)({ summary: 'Submit appeal for frozen account' })];
        __esDecorate(_classThis, null, _register_decorators, { kind: "method", name: "register", static: false, private: false, access: { has: function (obj) { return "register" in obj; }, get: function (obj) { return obj.register; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _login_decorators, { kind: "method", name: "login", static: false, private: false, access: { has: function (obj) { return "login" in obj; }, get: function (obj) { return obj.login; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getProfile_decorators, { kind: "method", name: "getProfile", static: false, private: false, access: { has: function (obj) { return "getProfile" in obj; }, get: function (obj) { return obj.getProfile; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _updateProfile_decorators, { kind: "method", name: "updateProfile", static: false, private: false, access: { has: function (obj) { return "updateProfile" in obj; }, get: function (obj) { return obj.updateProfile; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _changePassword_decorators, { kind: "method", name: "changePassword", static: false, private: false, access: { has: function (obj) { return "changePassword" in obj; }, get: function (obj) { return obj.changePassword; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findAll_decorators, { kind: "method", name: "findAll", static: false, private: false, access: { has: function (obj) { return "findAll" in obj; }, get: function (obj) { return obj.findAll; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _findOne_decorators, { kind: "method", name: "findOne", static: false, private: false, access: { has: function (obj) { return "findOne" in obj; }, get: function (obj) { return obj.findOne; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _freezeUser_decorators, { kind: "method", name: "freezeUser", static: false, private: false, access: { has: function (obj) { return "freezeUser" in obj; }, get: function (obj) { return obj.freezeUser; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _unfreezeUser_decorators, { kind: "method", name: "unfreezeUser", static: false, private: false, access: { has: function (obj) { return "unfreezeUser" in obj; }, get: function (obj) { return obj.unfreezeUser; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _updateUserStatus_decorators, { kind: "method", name: "updateUserStatus", static: false, private: false, access: { has: function (obj) { return "updateUserStatus" in obj; }, get: function (obj) { return obj.updateUserStatus; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _submitAppeal_decorators, { kind: "method", name: "submitAppeal", static: false, private: false, access: { has: function (obj) { return "submitAppeal" in obj; }, get: function (obj) { return obj.submitAppeal; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        UserController = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return UserController = _classThis;
}();
exports.UserController = UserController;
