"use strict";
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
Object.defineProperty(exports, "__esModule", { value: true });
exports.BaseController = void 0;
var common_1 = require("@nestjs/common");
var BaseController = /** @class */ (function () {
    function BaseController(db) {
        this.logger = new common_1.Logger(BaseController.name);
        this.db = db;
    }
    BaseController.prototype.getRepository = function () {
        return this.db.getRepository(this.entity);
    };
    BaseController.prototype.findOneById = function (id) {
        return __awaiter(this, void 0, void 0, function () {
            var entity;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0: return [4 /*yield*/, this.getRepository().findOne({ where: { id: id } })];
                    case 1:
                        entity = _a.sent();
                        if (!entity) {
                            throw new common_1.NotFoundException("".concat(this.entityName, " with ID ").concat(id, " not found"));
                        }
                        return [2 /*return*/, entity];
                }
            });
        });
    };
    BaseController.prototype.create = function (data) {
        return __awaiter(this, void 0, void 0, function () {
            var repo, entity, error_1;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0:
                        _a.trys.push([0, 2, , 3]);
                        repo = this.getRepository();
                        entity = repo.create(data);
                        return [4 /*yield*/, repo.save(entity)];
                    case 1: return [2 /*return*/, _a.sent()];
                    case 2:
                        error_1 = _a.sent();
                        this.handleError(error_1);
                        return [3 /*break*/, 3];
                    case 3: return [2 /*return*/];
                }
            });
        });
    };
    BaseController.prototype.updateEntity = function (id, data) {
        return __awaiter(this, void 0, void 0, function () {
            var entity, error_2;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0:
                        _a.trys.push([0, 3, , 4]);
                        return [4 /*yield*/, this.findOneById(id)];
                    case 1:
                        entity = _a.sent();
                        Object.assign(entity, data);
                        return [4 /*yield*/, this.getRepository().save(entity)];
                    case 2: return [2 /*return*/, _a.sent()];
                    case 3:
                        error_2 = _a.sent();
                        this.handleError(error_2);
                        return [3 /*break*/, 4];
                    case 4: return [2 /*return*/];
                }
            });
        });
    };
    BaseController.prototype.delete = function (id) {
        return __awaiter(this, void 0, void 0, function () {
            var entity, error_3;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0:
                        _a.trys.push([0, 3, , 4]);
                        return [4 /*yield*/, this.findOneById(id)];
                    case 1:
                        entity = _a.sent();
                        return [4 /*yield*/, this.getRepository().remove(entity)];
                    case 2:
                        _a.sent();
                        return [2 /*return*/, { message: "".concat(this.entityName, " deleted successfully") }];
                    case 3:
                        error_3 = _a.sent();
                        this.handleError(error_3);
                        return [3 /*break*/, 4];
                    case 4: return [2 /*return*/];
                }
            });
        });
    };
    BaseController.prototype.findAll = function (pagination, filters) {
        return __awaiter(this, void 0, void 0, function () {
            var _a, _b, page, _c, limit, _d, sort, _e, order, skip, _f, data, total, totalPages, error_4;
            var _g;
            return __generator(this, function (_h) {
                switch (_h.label) {
                    case 0:
                        _a = pagination || {}, _b = _a.page, page = _b === void 0 ? 1 : _b, _c = _a.limit, limit = _c === void 0 ? 10 : _c, _d = _a.sort, sort = _d === void 0 ? 'createdAt' : _d, _e = _a.order, order = _e === void 0 ? 'DESC' : _e;
                        skip = (page - 1) * limit;
                        _h.label = 1;
                    case 1:
                        _h.trys.push([1, 3, , 4]);
                        return [4 /*yield*/, this.getRepository().findAndCount({
                                skip: skip,
                                take: limit,
                                order: (_g = {}, _g[sort] = order, _g),
                                where: filters || {},
                            })];
                    case 2:
                        _f = _h.sent(), data = _f[0], total = _f[1];
                        totalPages = Math.ceil(total / limit);
                        return [2 /*return*/, {
                                data: data,
                                meta: { total: total, page: page, limit: limit, totalPages: totalPages, hasMore: page < totalPages },
                            }];
                    case 3:
                        error_4 = _h.sent();
                        this.handleError(error_4);
                        return [3 /*break*/, 4];
                    case 4: return [2 /*return*/];
                }
            });
        });
    };
    BaseController.prototype.handleError = function (error) {
        var _a, _b;
        if ((_b = (_a = error.code) === null || _a === void 0 ? void 0 : _a.startsWith) === null || _b === void 0 ? void 0 : _b.call(_a, '23505')) {
            throw new common_1.ConflictException('Resource with these credentials already exists');
        }
        if (error.code === '23503') {
            throw new common_1.NotFoundException('Referenced resource not found');
        }
        this.logger.error('Database Error:', error);
        throw new common_1.InternalServerErrorException('An unexpected error occurred');
    };
    return BaseController;
}());
exports.BaseController = BaseController;
