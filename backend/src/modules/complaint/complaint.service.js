"use strict";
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
exports.ComplaintService = void 0;
var common_1 = require("@nestjs/common");
var complaint_entity_1 = require("./complaint.entity");
var ComplaintService = function () {
    var _classDecorators = [(0, common_1.Injectable)()];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var ComplaintService = _classThis = /** @class */ (function () {
        function ComplaintService_1(complaintRepository) {
            this.complaintRepository = complaintRepository;
            this.logger = new common_1.Logger(ComplaintService.name);
        }
        ComplaintService_1.prototype.createComplaint = function (complainantId, complainantType, dto) {
            return __awaiter(this, void 0, void 0, function () {
                var complaint;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            complaint = this.complaintRepository.create({
                                complainantId: complainantId,
                                complainantType: complainantType,
                                category: dto.category,
                                title: dto.title,
                                description: dto.description,
                                evidence: dto.evidence || null,
                                captainId: dto.captainId || null,
                                orderId: dto.orderId || null,
                                status: complaint_entity_1.ComplaintStatus.PENDING,
                            });
                            return [4 /*yield*/, this.complaintRepository.save(complaint)];
                        case 1: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        ComplaintService_1.prototype.findAll = function (pagination, filters) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, complaints, total;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.complaintRepository.findAndCount({
                                    where: filters || {},
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                    relations: ['complainant', 'captain', 'order'],
                                })];
                        case 1:
                            _a = _c.sent(), complaints = _a[0], total = _a[1];
                            return [2 /*return*/, {
                                    data: complaints,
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
        ComplaintService_1.prototype.findById = function (id) {
            return __awaiter(this, void 0, void 0, function () {
                var complaint;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.complaintRepository.findOne({
                                where: { id: id },
                                relations: ['complainant', 'captain', 'order'],
                            })];
                        case 1:
                            complaint = _a.sent();
                            if (!complaint) {
                                throw new common_1.NotFoundException('Complaint not found');
                            }
                            return [2 /*return*/, complaint];
                    }
                });
            });
        };
        ComplaintService_1.prototype.reviewComplaint = function (id, resolvedBy, dto) {
            return __awaiter(this, void 0, void 0, function () {
                var complaint;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.findById(id)];
                        case 1:
                            complaint = _a.sent();
                            complaint.status = dto.status;
                            complaint.resolutionNotes = dto.resolutionNotes;
                            complaint.resolvedBy = resolvedBy;
                            complaint.resolutionDate = new Date();
                            return [4 /*yield*/, this.complaintRepository.save(complaint)];
                        case 2: return [2 /*return*/, _a.sent()];
                    }
                });
            });
        };
        ComplaintService_1.prototype.findByUser = function (userId, pagination) {
            return __awaiter(this, void 0, void 0, function () {
                var page, limit, sort, order, _a, complaints, total;
                var _b;
                return __generator(this, function (_c) {
                    switch (_c.label) {
                        case 0:
                            page = pagination.page, limit = pagination.limit, sort = pagination.sort, order = pagination.order;
                            return [4 /*yield*/, this.complaintRepository.findAndCount({
                                    where: { complainantId: userId },
                                    skip: (page - 1) * limit,
                                    take: limit,
                                    order: (_b = {}, _b[sort] = order, _b),
                                })];
                        case 1:
                            _a = _c.sent(), complaints = _a[0], total = _a[1];
                            return [2 /*return*/, {
                                    data: complaints,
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
        ComplaintService_1.prototype.getStats = function () {
            return __awaiter(this, void 0, void 0, function () {
                var total, pending, inReview, resolved, closed, byCategory;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0: return [4 /*yield*/, this.complaintRepository.count()];
                        case 1:
                            total = _a.sent();
                            return [4 /*yield*/, this.complaintRepository.count({ where: { status: complaint_entity_1.ComplaintStatus.PENDING } })];
                        case 2:
                            pending = _a.sent();
                            return [4 /*yield*/, this.complaintRepository.count({ where: { status: complaint_entity_1.ComplaintStatus.IN_REVIEW } })];
                        case 3:
                            inReview = _a.sent();
                            return [4 /*yield*/, this.complaintRepository.count({ where: { status: complaint_entity_1.ComplaintStatus.RESOLVED } })];
                        case 4:
                            resolved = _a.sent();
                            return [4 /*yield*/, this.complaintRepository.count({ where: { status: complaint_entity_1.ComplaintStatus.CLOSED } })];
                        case 5:
                            closed = _a.sent();
                            return [4 /*yield*/, this.complaintRepository
                                    .createQueryBuilder('complaint')
                                    .select('complaint.category', 'category')
                                    .addSelect('COUNT(*)', 'count')
                                    .groupBy('complaint.category')
                                    .getRawMany()];
                        case 6:
                            byCategory = _a.sent();
                            return [2 /*return*/, { total: total, pending: pending, inReview: inReview, resolved: resolved, closed: closed, byCategory: byCategory }];
                    }
                });
            });
        };
        return ComplaintService_1;
    }());
    __setFunctionName(_classThis, "ComplaintService");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        ComplaintService = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return ComplaintService = _classThis;
}();
exports.ComplaintService = ComplaintService;
