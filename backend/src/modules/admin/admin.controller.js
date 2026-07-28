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
exports.AdminController = void 0;
var common_1 = require("@nestjs/common");
var swagger_1 = require("@nestjs/swagger");
var roles_decorator_1 = require("@common/decorators/roles.decorator");
var AdminController = function () {
    var _classDecorators = [(0, swagger_1.ApiTags)('admin'), (0, common_1.Controller)('admin'), (0, swagger_1.ApiBearerAuth)('JWT'), (0, roles_decorator_1.Roles)('administrator')];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var _instanceExtraInitializers = [];
    var _getDashboard_decorators;
    var _getReports_decorators;
    var _getUserStats_decorators;
    var AdminController = _classThis = /** @class */ (function () {
        function AdminController_1(adminService, orderService, captainService, subscriptionService, complaintService) {
            this.adminService = (__runInitializers(this, _instanceExtraInitializers), adminService);
            this.orderService = orderService;
            this.captainService = captainService;
            this.subscriptionService = subscriptionService;
            this.complaintService = complaintService;
        }
        AdminController_1.prototype.getDashboard = function () {
            return __awaiter(this, void 0, void 0, function () {
                var _a, dashboard, orderStats, captainStats, subscriptionStats, complaintStats;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0: return [4 /*yield*/, Promise.all([
                                this.adminService.getDashboardStats(),
                                this.orderService.getAdminStats(),
                                this.captainService.getAdminStats(),
                                this.subscriptionService.getStats(),
                                this.complaintService.getStats(),
                            ])];
                        case 1:
                            _a = _b.sent(), dashboard = _a[0], orderStats = _a[1], captainStats = _a[2], subscriptionStats = _a[3], complaintStats = _a[4];
                            return [2 /*return*/, {
                                    success: true,
                                    data: {
                                        dashboard: dashboard,
                                        orders: orderStats,
                                        captains: captainStats,
                                        subscriptions: subscriptionStats,
                                        complaints: complaintStats,
                                    },
                                }];
                    }
                });
            });
        };
        AdminController_1.prototype.getReports = function (type) {
            return __awaiter(this, void 0, void 0, function () {
                var validTypes, report, _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            if (!type) {
                                throw new common_1.BadRequestException('Report type is required');
                            }
                            validTypes = ['revenue', 'deliveries', 'subscriptions', 'complaints', 'user-growth', 'ratings'];
                            if (!validTypes.includes(type)) {
                                throw new common_1.BadRequestException("Invalid report type. Valid types: ".concat(validTypes.join(', ')));
                            }
                            _a = type;
                            switch (_a) {
                                case 'deliveries': return [3 /*break*/, 1];
                                case 'subscriptions': return [3 /*break*/, 3];
                                case 'complaints': return [3 /*break*/, 5];
                            }
                            return [3 /*break*/, 7];
                        case 1: return [4 /*yield*/, this.orderService.getAdminStats()];
                        case 2:
                            report = _b.sent();
                            return [3 /*break*/, 9];
                        case 3: return [4 /*yield*/, this.subscriptionService.getStats()];
                        case 4:
                            report = _b.sent();
                            return [3 /*break*/, 9];
                        case 5: return [4 /*yield*/, this.complaintService.getStats()];
                        case 6:
                            report = _b.sent();
                            return [3 /*break*/, 9];
                        case 7: return [4 /*yield*/, this.adminService.getReports(type)];
                        case 8:
                            report = _b.sent();
                            _b.label = 9;
                        case 9: return [2 /*return*/, { success: true, data: report }];
                    }
                });
            });
        };
        AdminController_1.prototype.getUserStats = function () {
            return __awaiter(this, void 0, void 0, function () {
                var _a;
                return __generator(this, function (_b) {
                    switch (_b.label) {
                        case 0:
                            _a = { success: true };
                            return [4 /*yield*/, this.adminService.getUserStats()];
                        case 1: return [2 /*return*/, (_a.data = _b.sent(), _a)];
                    }
                });
            });
        };
        return AdminController_1;
    }());
    __setFunctionName(_classThis, "AdminController");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        _getDashboard_decorators = [(0, common_1.Get)('dashboard'), (0, swagger_1.ApiOperation)({ summary: 'Get admin dashboard statistics' })];
        _getReports_decorators = [(0, common_1.Get)('reports'), (0, swagger_1.ApiOperation)({ summary: 'Generate reports' })];
        _getUserStats_decorators = [(0, common_1.Get)('users/stats'), (0, swagger_1.ApiOperation)({ summary: 'Get user statistics' })];
        __esDecorate(_classThis, null, _getDashboard_decorators, { kind: "method", name: "getDashboard", static: false, private: false, access: { has: function (obj) { return "getDashboard" in obj; }, get: function (obj) { return obj.getDashboard; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getReports_decorators, { kind: "method", name: "getReports", static: false, private: false, access: { has: function (obj) { return "getReports" in obj; }, get: function (obj) { return obj.getReports; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(_classThis, null, _getUserStats_decorators, { kind: "method", name: "getUserStats", static: false, private: false, access: { has: function (obj) { return "getUserStats" in obj; }, get: function (obj) { return obj.getUserStats; } }, metadata: _metadata }, null, _instanceExtraInitializers);
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        AdminController = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return AdminController = _classThis;
}();
exports.AdminController = AdminController;
