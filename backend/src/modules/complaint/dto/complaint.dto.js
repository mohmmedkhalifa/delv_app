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
Object.defineProperty(exports, "__esModule", { value: true });
exports.ReviewComplaintDto = exports.CreateComplaintDto = void 0;
var class_validator_1 = require("class-validator");
var swagger_1 = require("@nestjs/swagger");
var CreateComplaintDto = function () {
    var _a;
    var _category_decorators;
    var _category_initializers = [];
    var _category_extraInitializers = [];
    var _title_decorators;
    var _title_initializers = [];
    var _title_extraInitializers = [];
    var _description_decorators;
    var _description_initializers = [];
    var _description_extraInitializers = [];
    var _evidence_decorators;
    var _evidence_initializers = [];
    var _evidence_extraInitializers = [];
    var _captainId_decorators;
    var _captainId_initializers = [];
    var _captainId_extraInitializers = [];
    var _orderId_decorators;
    var _orderId_initializers = [];
    var _orderId_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CreateComplaintDto() {
                this.category = __runInitializers(this, _category_initializers, void 0);
                this.title = (__runInitializers(this, _category_extraInitializers), __runInitializers(this, _title_initializers, void 0));
                this.description = (__runInitializers(this, _title_extraInitializers), __runInitializers(this, _description_initializers, void 0));
                this.evidence = (__runInitializers(this, _description_extraInitializers), __runInitializers(this, _evidence_initializers, void 0));
                this.captainId = (__runInitializers(this, _evidence_extraInitializers), __runInitializers(this, _captainId_initializers, void 0));
                this.orderId = (__runInitializers(this, _captainId_extraInitializers), __runInitializers(this, _orderId_initializers, void 0));
                __runInitializers(this, _orderId_extraInitializers);
            }
            return CreateComplaintDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _category_decorators = [(0, swagger_1.ApiProperty)({ description: 'Category', enum: ['abuse', 'fraud', 'fake_information', 'delivery_issue', 'other'] }), (0, class_validator_1.IsEnum)(['abuse', 'fraud', 'fake_information', 'delivery_issue', 'other'])];
            _title_decorators = [(0, swagger_1.ApiProperty)({ description: 'Title' }), (0, class_validator_1.IsString)()];
            _description_decorators = [(0, swagger_1.ApiProperty)({ description: 'Description' }), (0, class_validator_1.IsString)()];
            _evidence_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Evidence image URL' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _captainId_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Captain ID (if complaint is about a captain)' }), (0, class_validator_1.IsUUID)(), (0, class_validator_1.IsOptional)()];
            _orderId_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Order ID (if complaint is about an order)' }), (0, class_validator_1.IsUUID)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _category_decorators, { kind: "field", name: "category", static: false, private: false, access: { has: function (obj) { return "category" in obj; }, get: function (obj) { return obj.category; }, set: function (obj, value) { obj.category = value; } }, metadata: _metadata }, _category_initializers, _category_extraInitializers);
            __esDecorate(null, null, _title_decorators, { kind: "field", name: "title", static: false, private: false, access: { has: function (obj) { return "title" in obj; }, get: function (obj) { return obj.title; }, set: function (obj, value) { obj.title = value; } }, metadata: _metadata }, _title_initializers, _title_extraInitializers);
            __esDecorate(null, null, _description_decorators, { kind: "field", name: "description", static: false, private: false, access: { has: function (obj) { return "description" in obj; }, get: function (obj) { return obj.description; }, set: function (obj, value) { obj.description = value; } }, metadata: _metadata }, _description_initializers, _description_extraInitializers);
            __esDecorate(null, null, _evidence_decorators, { kind: "field", name: "evidence", static: false, private: false, access: { has: function (obj) { return "evidence" in obj; }, get: function (obj) { return obj.evidence; }, set: function (obj, value) { obj.evidence = value; } }, metadata: _metadata }, _evidence_initializers, _evidence_extraInitializers);
            __esDecorate(null, null, _captainId_decorators, { kind: "field", name: "captainId", static: false, private: false, access: { has: function (obj) { return "captainId" in obj; }, get: function (obj) { return obj.captainId; }, set: function (obj, value) { obj.captainId = value; } }, metadata: _metadata }, _captainId_initializers, _captainId_extraInitializers);
            __esDecorate(null, null, _orderId_decorators, { kind: "field", name: "orderId", static: false, private: false, access: { has: function (obj) { return "orderId" in obj; }, get: function (obj) { return obj.orderId; }, set: function (obj, value) { obj.orderId = value; } }, metadata: _metadata }, _orderId_initializers, _orderId_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CreateComplaintDto = CreateComplaintDto;
var ReviewComplaintDto = function () {
    var _a;
    var _resolutionNotes_decorators;
    var _resolutionNotes_initializers = [];
    var _resolutionNotes_extraInitializers = [];
    var _status_decorators;
    var _status_initializers = [];
    var _status_extraInitializers = [];
    return _a = /** @class */ (function () {
            function ReviewComplaintDto() {
                this.resolutionNotes = __runInitializers(this, _resolutionNotes_initializers, void 0);
                this.status = (__runInitializers(this, _resolutionNotes_extraInitializers), __runInitializers(this, _status_initializers, void 0));
                __runInitializers(this, _status_extraInitializers);
            }
            return ReviewComplaintDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _resolutionNotes_decorators = [(0, swagger_1.ApiProperty)({ description: 'Resolution notes' }), (0, class_validator_1.IsString)()];
            _status_decorators = [(0, swagger_1.ApiProperty)({ description: 'New status', enum: ['in_review', 'resolved', 'closed'] }), (0, class_validator_1.IsEnum)(['in_review', 'resolved', 'closed'])];
            __esDecorate(null, null, _resolutionNotes_decorators, { kind: "field", name: "resolutionNotes", static: false, private: false, access: { has: function (obj) { return "resolutionNotes" in obj; }, get: function (obj) { return obj.resolutionNotes; }, set: function (obj, value) { obj.resolutionNotes = value; } }, metadata: _metadata }, _resolutionNotes_initializers, _resolutionNotes_extraInitializers);
            __esDecorate(null, null, _status_decorators, { kind: "field", name: "status", static: false, private: false, access: { has: function (obj) { return "status" in obj; }, get: function (obj) { return obj.status; }, set: function (obj, value) { obj.status = value; } }, metadata: _metadata }, _status_initializers, _status_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.ReviewComplaintDto = ReviewComplaintDto;
