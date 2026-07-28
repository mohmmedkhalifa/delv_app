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
var __rest = (this && this.__rest) || function (s, e) {
    var t = {};
    for (var p in s) if (Object.prototype.hasOwnProperty.call(s, p) && e.indexOf(p) < 0)
        t[p] = s[p];
    if (s != null && typeof Object.getOwnPropertySymbols === "function")
        for (var i = 0, p = Object.getOwnPropertySymbols(s); i < p.length; i++) {
            if (e.indexOf(p[i]) < 0 && Object.prototype.propertyIsEnumerable.call(s, p[i]))
                t[p[i]] = s[p[i]];
        }
    return t;
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.UserService = void 0;
var common_1 = require("@nestjs/common");
var bcrypt = require("bcrypt");
var user_entity_1 = require("./user.entity");
var UserService = function () {
    var _classDecorators = [(0, common_1.Injectable)()];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var UserService = _classThis = /** @class */ (function () {
        function UserService_1(userRepository) {
            this.userRepository = userRepository;
            this.logger = new common_1.Logger(UserService.name);
        }
        UserService_1.prototype.register = function (createUserDto) {
            return __awaiter(this, void 0, void 0, function () {
                var existing, hashedPassword, user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userRepository.findOne({
                                where: [{ phone: createUserDto.phone }, { nationalId: createUserDto.nationalId }],
                            })];
                        case 1:
                            existing = _a.sent();
                            if (existing) {
                                throw new common_1.ConflictException('User with this phone or national ID already exists');
                            }
                            return [4 /*yield*/, bcrypt.hash(createUserDto.password, 10)];
                        case 2:
                            hashedPassword = _a.sent();
                            user = this.userRepository.create(__assign(__assign({}, createUserDto), { password: hashedPassword, role: user_entity_1.UserRole.CUSTOMER, status: user_entity_1.UserStatus.PENDING, rating: 5.0 }));
                            return [4 /*yield*/, this.userRepository.save(user)];
                        case 3: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        UserService_1.prototype.validateUser = function (phone, password) {
            return __awaiter(this, void 0, void 0, function () {
                var user, isMatch, _, nationalId, result;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userRepository.findOne({
                                where: { phone: phone },
                                select: ['id', 'fullName', 'email', 'password', 'role', 'status', 'phone', 'rating', 'nationalId'],
                            })];
                        case 1:
                            user = _a.sent();
                            if (!user) {
                                return [2 /*return*/, null];
                            }
                            return [4 /*yield*/, bcrypt.compare(password, user.password)];
                        case 2:
                            isMatch = _a.sent();
                            if (!isMatch) {
                                return [2 /*return*/, null];
                            }
                            _ = user.password, nationalId = user.nationalId, result = __rest(user, ["password", "nationalId"]);
                            return [2 /*return*/, result];
                    }
                });
            });
        };
        UserService_1.prototype.findById = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userRepository.findOne({ where: { id: id } })];
                        case 1:
                            user = _a.sent();
                            if (!user) {
                                throw new common_1.NotFoundException("User with ID ".concat(id, " not found"));
                            }
                            return [2 /*return*/, user];
                    }
                });
            });
        };
        UserService_1.prototype.updateProfile = function (userId, updateUserDto) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(userId)];
                        case 1:
                            user = _a.sent();
                            Object.assign(user, updateUserDto);
                            return [4 /*yield*/, this.userRepository.save(user)];
                        case 2: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        UserService_1.prototype.changePassword = function (userId, oldPassword, newPassword) {
            return __awaiter(this, void 0, void 0, function () {
                var user, _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0: return [4 /*yield*/, this.findById(userId)];
                        case 1:
                            user = _b.sent();
                            return [4 /*yield*/, bcrypt.compare(oldPassword, user.password)];
                        case 2:
                            if (!(_b.sent())) {
                                throw new common_1.BadRequestException('Current password is incorrect');
                            }
                            _a = user;
                            return [4 /*yield*/, bcrypt.hash(newPassword, 10)];
                        case 3:
                            _a.password = _b.sent();
                            return [4 /*yield*/, this.userRepository.save(user)];
                        case 4:
                            _b.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        UserService_1.prototype.freezeUser = function (userId, reason, duration) {
            return __awaiter(this, void 0, void 0, function () {
                var user, freezeUntil;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(userId)];
                        case 1:
                            user = _a.sent();
                            if (user.status === user_entity_1.UserStatus.FROZEN) {
                                throw new common_1.BadRequestException('User is already frozen');
                            }
                            freezeUntil = duration
                                ? new Date(Date.now() + duration * 24 * 60 * 60 * 1000)
                                : new Date(Date.now() + 30 * 24 * 60 * 60 * 1000);
                            user.status = user_entity_1.UserStatus.FROZEN;
                            user.frozenUntil = freezeUntil;
                            user.frozenReason = reason || null;
                            user.hasAppealed = false;
                            return [4 /*yield*/, this.userRepository.save(user)];
                        case 2:
                            _a.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        UserService_1.prototype.unfreezeUser = function (userId) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(userId)];
                        case 1:
                            user = _a.sent();
                            user.status = user_entity_1.UserStatus.ACTIVE;
                            user.frozenUntil = null;
                            user.frozenReason = null;
                            return [4 /*yield*/, this.userRepository.save(user)];
                        case 2:
                            _a.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        UserService_1.prototype.updateStatus = function (userId, status) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(userId)];
                        case 1:
                            user = _a.sent();
                            user.status = status;
                            return [4 /*yield*/, this.userRepository.save(user)];
                        case 2:
                            _a.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        UserService_1.prototype.checkAverageRating = function (userId) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(userId)];
                        case 1:
                            user = _a.sent();
                            return [2 /*return*/, {
                                    shouldFreeze: Number(user.averageRating) <= 2.0,
                                    currentRating: Number(user.averageRating),
                                }];
                    }
                });
            });
        };
        UserService_1.prototype.approveAppeal = function (userId) {
            return __awaiter(this, void 0, void 0, function () {
                var user;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(userId)];
                        case 1:
                            user = _a.sent();
                            user.status = user_entity_1.UserStatus.ACTIVE;
                            user.frozenUntil = null;
                            user.frozenReason = null;
                            user.hasAppealed = false;
                            user.appealReason = null;
                            return [4 /*yield*/, this.userRepository.save(user)];
                        case 2:
                            _a.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        UserService_1.prototype.findByPhone = function (phone) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    return [2 /*return*/, this.userRepository.findOne({ where: { phone: phone } })];
                });
            });
        };
        UserService_1.prototype.findByNationalId = function (nationalId) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    return [2 /*return*/, this.userRepository.findOne({ where: { nationalId: nationalId } })];
                });
            });
        };
        UserService_1.prototype.findByEmail = function (email) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    return [2 /*return*/, this.userRepository.findOne({ where: { email: email } })];
                });
            });
        };
        UserService_1.prototype.updateNotificationToken = function (userId, token, deviceId) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userRepository.update(userId, {
                                notificationToken: token,
                                deviceId: deviceId || null,
                            })];
                        case 1:
                            _a.sent();
                            return [2 /*return*/];
                    }
                });
            });
        };
        UserService_1.prototype.findAllPaginated = function (pagination, filters) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, users, total, totalPages;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.userRepository.findAndCount({
                                    where: filters || {},
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                    select: [
                                        'id', 'fullName', 'phone', 'email', 'role', 'status',
                                        'rating', 'totalOrders', 'averageRating', 'createdAt',
                                    ],
                                })];
                        case 1:
                            _a = _c.sent(), users = _a[0], total = _a[1];
                            totalPages = Math.ceil(total / limit);
                            return [2 /*return*/, {
                                    data: users,
                                    meta: { total: total, page: page, limit: limit, totalPages: totalPages, hasMore: page < totalPages },
                                }];
                    }
                });
            });
        };
        UserService_1.prototype.sanitize = function (user) {
            var password = user.password, nationalIdImage = user.nationalIdImage, deviceId = user.deviceId, rest = __rest(user, ["password", "nationalIdImage", "deviceId"]);
            return rest;
        };
        UserService_1.prototype.sanitizeMany = function (users) {
            var _this = this;
            return users.map(function (u) { return _this.sanitize(u); });
        };
        UserService_1.prototype.getStats = function () {
            return __awaiter(this, void 0, void 0, function () {
                var total, active, frozen, pending;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.userRepository.count()];
                        case 1:
                            total = _a.sent();
                            return [4 /*yield*/, this.userRepository.count({ where: { status: user_entity_1.UserStatus.ACTIVE } })];
                        case 2:
                            active = _a.sent();
                            return [4 /*yield*/, this.userRepository.count({ where: { status: user_entity_1.UserStatus.FROZEN } })];
                        case 3:
                            frozen = _a.sent();
                            return [4 /*yield*/, this.userRepository.count({ where: { status: user_entity_1.UserStatus.PENDING } })];
                        case 4:
                            pending = _a.sent();
                            return [2 /*return*/, { total: total, active: active, frozen: frozen, pending: pending }];
                    }
                });
            });
        };
        return UserService_1;
    }());
    __setFunctionName(_classThis, "UserService");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        UserService = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return UserService = _classThis;
}();
exports.UserService = UserService;
