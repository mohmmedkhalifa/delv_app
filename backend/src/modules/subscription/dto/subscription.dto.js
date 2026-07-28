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
exports.ReviewSubscriptionDto = exports.CreateSubscriptionDto = void 0;
var class_validator_1 = require("class-validator");
var swagger_1 = require("@nestjs/swagger");
var CreateSubscriptionDto = function () {
    var _a;
    var _captainId_decorators;
    var _captainId_initializers = [];
    var _captainId_extraInitializers = [];
    var _paymentMethod_decorators;
    var _paymentMethod_initializers = [];
    var _paymentMethod_extraInitializers = [];
    var _amount_decorators;
    var _amount_initializers = [];
    var _amount_extraInitializers = [];
    var _paymentProofImage_decorators;
    var _paymentProofImage_initializers = [];
    var _paymentProofImage_extraInitializers = [];
    var _senderName_decorators;
    var _senderName_initializers = [];
    var _senderName_extraInitializers = [];
    var _transactionDate_decorators;
    var _transactionDate_initializers = [];
    var _transactionDate_extraInitializers = [];
    var _transactionId_decorators;
    var _transactionId_initializers = [];
    var _transactionId_extraInitializers = [];
    var _notes_decorators;
    var _notes_initializers = [];
    var _notes_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CreateSubscriptionDto() {
                this.captainId = __runInitializers(this, _captainId_initializers, void 0);
                this.paymentMethod = (__runInitializers(this, _captainId_extraInitializers), __runInitializers(this, _paymentMethod_initializers, void 0));
                this.amount = (__runInitializers(this, _paymentMethod_extraInitializers), __runInitializers(this, _amount_initializers, void 0));
                this.paymentProofImage = (__runInitializers(this, _amount_extraInitializers), __runInitializers(this, _paymentProofImage_initializers, void 0));
                this.senderName = (__runInitializers(this, _paymentProofImage_extraInitializers), __runInitializers(this, _senderName_initializers, void 0));
                this.transactionDate = (__runInitializers(this, _senderName_extraInitializers), __runInitializers(this, _transactionDate_initializers, void 0));
                this.transactionId = (__runInitializers(this, _transactionDate_extraInitializers), __runInitializers(this, _transactionId_initializers, void 0));
                this.notes = (__runInitializers(this, _transactionId_extraInitializers), __runInitializers(this, _notes_initializers, void 0));
                __runInitializers(this, _notes_extraInitializers);
            }
            return CreateSubscriptionDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _captainId_decorators = [(0, swagger_1.ApiProperty)({ description: 'Captain ID' }), (0, class_validator_1.IsUUID)()];
            _paymentMethod_decorators = [(0, swagger_1.ApiProperty)({ description: 'Payment method', enum: ['Jawwal Pay', 'PalPay', 'Bank of Palestine'] }), (0, class_validator_1.IsEnum)(['Jawwal Pay', 'PalPay', 'Bank of Palestine'])];
            _amount_decorators = [(0, swagger_1.ApiProperty)({ description: 'Amount in ILS' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0)];
            _paymentProofImage_decorators = [(0, swagger_1.ApiProperty)({ description: 'Payment receipt image URL' }), (0, class_validator_1.IsString)()];
            _senderName_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Sender name' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _transactionDate_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Transaction date' }), (0, class_validator_1.IsDateString)(), (0, class_validator_1.IsOptional)()];
            _transactionId_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Transaction ID' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _notes_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Additional notes' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _captainId_decorators, { kind: "field", name: "captainId", static: false, private: false, access: { has: function (obj) { return "captainId" in obj; }, get: function (obj) { return obj.captainId; }, set: function (obj, value) { obj.captainId = value; } }, metadata: _metadata }, _captainId_initializers, _captainId_extraInitializers);
            __esDecorate(null, null, _paymentMethod_decorators, { kind: "field", name: "paymentMethod", static: false, private: false, access: { has: function (obj) { return "paymentMethod" in obj; }, get: function (obj) { return obj.paymentMethod; }, set: function (obj, value) { obj.paymentMethod = value; } }, metadata: _metadata }, _paymentMethod_initializers, _paymentMethod_extraInitializers);
            __esDecorate(null, null, _amount_decorators, { kind: "field", name: "amount", static: false, private: false, access: { has: function (obj) { return "amount" in obj; }, get: function (obj) { return obj.amount; }, set: function (obj, value) { obj.amount = value; } }, metadata: _metadata }, _amount_initializers, _amount_extraInitializers);
            __esDecorate(null, null, _paymentProofImage_decorators, { kind: "field", name: "paymentProofImage", static: false, private: false, access: { has: function (obj) { return "paymentProofImage" in obj; }, get: function (obj) { return obj.paymentProofImage; }, set: function (obj, value) { obj.paymentProofImage = value; } }, metadata: _metadata }, _paymentProofImage_initializers, _paymentProofImage_extraInitializers);
            __esDecorate(null, null, _senderName_decorators, { kind: "field", name: "senderName", static: false, private: false, access: { has: function (obj) { return "senderName" in obj; }, get: function (obj) { return obj.senderName; }, set: function (obj, value) { obj.senderName = value; } }, metadata: _metadata }, _senderName_initializers, _senderName_extraInitializers);
            __esDecorate(null, null, _transactionDate_decorators, { kind: "field", name: "transactionDate", static: false, private: false, access: { has: function (obj) { return "transactionDate" in obj; }, get: function (obj) { return obj.transactionDate; }, set: function (obj, value) { obj.transactionDate = value; } }, metadata: _metadata }, _transactionDate_initializers, _transactionDate_extraInitializers);
            __esDecorate(null, null, _transactionId_decorators, { kind: "field", name: "transactionId", static: false, private: false, access: { has: function (obj) { return "transactionId" in obj; }, get: function (obj) { return obj.transactionId; }, set: function (obj, value) { obj.transactionId = value; } }, metadata: _metadata }, _transactionId_initializers, _transactionId_extraInitializers);
            __esDecorate(null, null, _notes_decorators, { kind: "field", name: "notes", static: false, private: false, access: { has: function (obj) { return "notes" in obj; }, get: function (obj) { return obj.notes; }, set: function (obj, value) { obj.notes = value; } }, metadata: _metadata }, _notes_initializers, _notes_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CreateSubscriptionDto = CreateSubscriptionDto;
var ReviewSubscriptionDto = function () {
    var _a;
    var _decision_decorators;
    var _decision_initializers = [];
    var _decision_extraInitializers = [];
    var _reviewNote_decorators;
    var _reviewNote_initializers = [];
    var _reviewNote_extraInitializers = [];
    var _additionalInfoRequested_decorators;
    var _additionalInfoRequested_initializers = [];
    var _additionalInfoRequested_extraInitializers = [];
    return _a = /** @class */ (function () {
            function ReviewSubscriptionDto() {
                this.decision = __runInitializers(this, _decision_initializers, void 0);
                this.reviewNote = (__runInitializers(this, _decision_extraInitializers), __runInitializers(this, _reviewNote_initializers, void 0));
                this.additionalInfoRequested = (__runInitializers(this, _reviewNote_extraInitializers), __runInitializers(this, _additionalInfoRequested_initializers, void 0));
                __runInitializers(this, _additionalInfoRequested_extraInitializers);
            }
            return ReviewSubscriptionDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _decision_decorators = [(0, swagger_1.ApiProperty)({ description: 'Decision', enum: ['approved', 'rejected', 'pending_additional_info'] }), (0, class_validator_1.IsEnum)(['approved', 'rejected', 'pending_additional_info'])];
            _reviewNote_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Review note' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _additionalInfoRequested_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Additional info requested' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _decision_decorators, { kind: "field", name: "decision", static: false, private: false, access: { has: function (obj) { return "decision" in obj; }, get: function (obj) { return obj.decision; }, set: function (obj, value) { obj.decision = value; } }, metadata: _metadata }, _decision_initializers, _decision_extraInitializers);
            __esDecorate(null, null, _reviewNote_decorators, { kind: "field", name: "reviewNote", static: false, private: false, access: { has: function (obj) { return "reviewNote" in obj; }, get: function (obj) { return obj.reviewNote; }, set: function (obj, value) { obj.reviewNote = value; } }, metadata: _metadata }, _reviewNote_initializers, _reviewNote_extraInitializers);
            __esDecorate(null, null, _additionalInfoRequested_decorators, { kind: "field", name: "additionalInfoRequested", static: false, private: false, access: { has: function (obj) { return "additionalInfoRequested" in obj; }, get: function (obj) { return obj.additionalInfoRequested; }, set: function (obj, value) { obj.additionalInfoRequested = value; } }, metadata: _metadata }, _additionalInfoRequested_initializers, _additionalInfoRequested_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.ReviewSubscriptionDto = ReviewSubscriptionDto;
