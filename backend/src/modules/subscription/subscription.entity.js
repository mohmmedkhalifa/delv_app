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
var __setFunctionName = (this && this.__setFunctionName) || function (f, name, prefix) {
    if (typeof name === "symbol") name = name.description ? "[".concat(name.description, "]") : "";
    return Object.defineProperty(f, "name", { configurable: true, value: prefix ? "".concat(prefix, " ", name) : name });
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.Subscription = exports.SubscriptionStatus = exports.PaymentMethod = void 0;
var typeorm_1 = require("typeorm");
var captain_entity_1 = require("@modules/captain/captain.entity");
var order_entity_1 = require("@modules/order/order.entity");
var PaymentMethod;
(function (PaymentMethod) {
    PaymentMethod["JAWWAL_PAY"] = "Jawwal Pay";
    PaymentMethod["PAL_PAY"] = "PalPay";
    PaymentMethod["BANK_OF_PALESTINE"] = "Bank of Palestine";
})(PaymentMethod || (exports.PaymentMethod = PaymentMethod = {}));
var SubscriptionStatus;
(function (SubscriptionStatus) {
    SubscriptionStatus["PENDING"] = "pending";
    SubscriptionStatus["APPROVED"] = "approved";
    SubscriptionStatus["REJECTED"] = "rejected";
    SubscriptionStatus["PENDING_ADDITIONAL_INFO"] = "pending_additional_info";
    SubscriptionStatus["EXPIRED"] = "expired";
})(SubscriptionStatus || (exports.SubscriptionStatus = SubscriptionStatus = {}));
var Subscription = function () {
    var _classDecorators = [(0, typeorm_1.Entity)('subscriptions')];
    var _classDescriptor;
    var _classExtraInitializers = [];
    var _classThis;
    var _id_decorators;
    var _id_initializers = [];
    var _id_extraInitializers = [];
    var _captainId_decorators;
    var _captainId_initializers = [];
    var _captainId_extraInitializers = [];
    var _paymentProofImage_decorators;
    var _paymentProofImage_initializers = [];
    var _paymentProofImage_extraInitializers = [];
    var _paymentMethod_decorators;
    var _paymentMethod_initializers = [];
    var _paymentMethod_extraInitializers = [];
    var _amount_decorators;
    var _amount_initializers = [];
    var _amount_extraInitializers = [];
    var _senderName_decorators;
    var _senderName_initializers = [];
    var _senderName_extraInitializers = [];
    var _transactionDate_decorators;
    var _transactionDate_initializers = [];
    var _transactionDate_extraInitializers = [];
    var _transactionId_decorators;
    var _transactionId_initializers = [];
    var _transactionId_extraInitializers = [];
    var _status_decorators;
    var _status_initializers = [];
    var _status_extraInitializers = [];
    var _reviewedBy_decorators;
    var _reviewedBy_initializers = [];
    var _reviewedBy_extraInitializers = [];
    var _reviewedAt_decorators;
    var _reviewedAt_initializers = [];
    var _reviewedAt_extraInitializers = [];
    var _reviewNote_decorators;
    var _reviewNote_initializers = [];
    var _reviewNote_extraInitializers = [];
    var _notes_decorators;
    var _notes_initializers = [];
    var _notes_extraInitializers = [];
    var _expiredAt_decorators;
    var _expiredAt_initializers = [];
    var _expiredAt_extraInitializers = [];
    var _createdAt_decorators;
    var _createdAt_initializers = [];
    var _createdAt_extraInitializers = [];
    var _updatedAt_decorators;
    var _updatedAt_initializers = [];
    var _updatedAt_extraInitializers = [];
    var _captain_decorators;
    var _captain_initializers = [];
    var _captain_extraInitializers = [];
    var _orders_decorators;
    var _orders_initializers = [];
    var _orders_extraInitializers = [];
    var Subscription = _classThis = /** @class */ (function () {
        function Subscription_1() {
            this.id = __runInitializers(this, _id_initializers, void 0);
            this.captainId = (__runInitializers(this, _id_extraInitializers), __runInitializers(this, _captainId_initializers, void 0));
            this.paymentProofImage = (__runInitializers(this, _captainId_extraInitializers), __runInitializers(this, _paymentProofImage_initializers, void 0));
            this.paymentMethod = (__runInitializers(this, _paymentProofImage_extraInitializers), __runInitializers(this, _paymentMethod_initializers, void 0));
            this.amount = (__runInitializers(this, _paymentMethod_extraInitializers), __runInitializers(this, _amount_initializers, void 0));
            this.senderName = (__runInitializers(this, _amount_extraInitializers), __runInitializers(this, _senderName_initializers, void 0));
            this.transactionDate = (__runInitializers(this, _senderName_extraInitializers), __runInitializers(this, _transactionDate_initializers, void 0));
            this.transactionId = (__runInitializers(this, _transactionDate_extraInitializers), __runInitializers(this, _transactionId_initializers, void 0));
            this.status = (__runInitializers(this, _transactionId_extraInitializers), __runInitializers(this, _status_initializers, void 0));
            this.reviewedBy = (__runInitializers(this, _status_extraInitializers), __runInitializers(this, _reviewedBy_initializers, void 0));
            this.reviewedAt = (__runInitializers(this, _reviewedBy_extraInitializers), __runInitializers(this, _reviewedAt_initializers, void 0));
            this.reviewNote = (__runInitializers(this, _reviewedAt_extraInitializers), __runInitializers(this, _reviewNote_initializers, void 0));
            this.notes = (__runInitializers(this, _reviewNote_extraInitializers), __runInitializers(this, _notes_initializers, void 0));
            this.expiredAt = (__runInitializers(this, _notes_extraInitializers), __runInitializers(this, _expiredAt_initializers, void 0));
            this.createdAt = (__runInitializers(this, _expiredAt_extraInitializers), __runInitializers(this, _createdAt_initializers, void 0));
            this.updatedAt = (__runInitializers(this, _createdAt_extraInitializers), __runInitializers(this, _updatedAt_initializers, void 0));
            this.captain = (__runInitializers(this, _updatedAt_extraInitializers), __runInitializers(this, _captain_initializers, void 0));
            this.orders = (__runInitializers(this, _captain_extraInitializers), __runInitializers(this, _orders_initializers, void 0));
            __runInitializers(this, _orders_extraInitializers);
        }
        return Subscription_1;
    }());
    __setFunctionName(_classThis, "Subscription");
    (function () {
        var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
        _id_decorators = [(0, typeorm_1.PrimaryGeneratedColumn)('uuid')];
        _captainId_decorators = [(0, typeorm_1.Column)({ name: 'captain_id', type: 'uuid' })];
        _paymentProofImage_decorators = [(0, typeorm_1.Column)({ name: 'payment_proof_image', type: 'varchar', nullable: true })];
        _paymentMethod_decorators = [(0, typeorm_1.Column)({ name: 'payment_method', type: 'enum', enum: PaymentMethod })];
        _amount_decorators = [(0, typeorm_1.Column)({ name: 'amount', type: 'decimal', precision: 10, scale: 2, default: 10.0 })];
        _senderName_decorators = [(0, typeorm_1.Column)({ name: 'sender_name', type: 'varchar', nullable: true })];
        _transactionDate_decorators = [(0, typeorm_1.Column)({ name: 'transaction_date', type: 'timestamp', nullable: true })];
        _transactionId_decorators = [(0, typeorm_1.Column)({ name: 'transaction_id', type: 'varchar', unique: true, nullable: true })];
        _status_decorators = [(0, typeorm_1.Column)({ name: 'status', type: 'enum', enum: SubscriptionStatus, default: SubscriptionStatus.PENDING })];
        _reviewedBy_decorators = [(0, typeorm_1.Column)({ name: 'reviewed_by', type: 'uuid', nullable: true })];
        _reviewedAt_decorators = [(0, typeorm_1.Column)({ name: 'reviewed_at', type: 'timestamp', nullable: true })];
        _reviewNote_decorators = [(0, typeorm_1.Column)({ name: 'review_note', type: 'text', nullable: true })];
        _notes_decorators = [(0, typeorm_1.Column)({ name: 'notes', type: 'text', nullable: true })];
        _expiredAt_decorators = [(0, typeorm_1.Column)({ name: 'expired_at', type: 'timestamp', nullable: true })];
        _createdAt_decorators = [(0, typeorm_1.CreateDateColumn)({ name: 'created_at' })];
        _updatedAt_decorators = [(0, typeorm_1.UpdateDateColumn)({ name: 'updated_at' })];
        _captain_decorators = [(0, typeorm_1.OneToOne)(function () { return captain_entity_1.Captain; }, function (captain) { return captain.subscriptions; }), (0, typeorm_1.JoinColumn)({ name: 'captain_id' })];
        _orders_decorators = [(0, typeorm_1.OneToMany)(function () { return order_entity_1.Order; }, function (order) { return order.subscriptionId; })];
        __esDecorate(null, null, _id_decorators, { kind: "field", name: "id", static: false, private: false, access: { has: function (obj) { return "id" in obj; }, get: function (obj) { return obj.id; }, set: function (obj, value) { obj.id = value; } }, metadata: _metadata }, _id_initializers, _id_extraInitializers);
        __esDecorate(null, null, _captainId_decorators, { kind: "field", name: "captainId", static: false, private: false, access: { has: function (obj) { return "captainId" in obj; }, get: function (obj) { return obj.captainId; }, set: function (obj, value) { obj.captainId = value; } }, metadata: _metadata }, _captainId_initializers, _captainId_extraInitializers);
        __esDecorate(null, null, _paymentProofImage_decorators, { kind: "field", name: "paymentProofImage", static: false, private: false, access: { has: function (obj) { return "paymentProofImage" in obj; }, get: function (obj) { return obj.paymentProofImage; }, set: function (obj, value) { obj.paymentProofImage = value; } }, metadata: _metadata }, _paymentProofImage_initializers, _paymentProofImage_extraInitializers);
        __esDecorate(null, null, _paymentMethod_decorators, { kind: "field", name: "paymentMethod", static: false, private: false, access: { has: function (obj) { return "paymentMethod" in obj; }, get: function (obj) { return obj.paymentMethod; }, set: function (obj, value) { obj.paymentMethod = value; } }, metadata: _metadata }, _paymentMethod_initializers, _paymentMethod_extraInitializers);
        __esDecorate(null, null, _amount_decorators, { kind: "field", name: "amount", static: false, private: false, access: { has: function (obj) { return "amount" in obj; }, get: function (obj) { return obj.amount; }, set: function (obj, value) { obj.amount = value; } }, metadata: _metadata }, _amount_initializers, _amount_extraInitializers);
        __esDecorate(null, null, _senderName_decorators, { kind: "field", name: "senderName", static: false, private: false, access: { has: function (obj) { return "senderName" in obj; }, get: function (obj) { return obj.senderName; }, set: function (obj, value) { obj.senderName = value; } }, metadata: _metadata }, _senderName_initializers, _senderName_extraInitializers);
        __esDecorate(null, null, _transactionDate_decorators, { kind: "field", name: "transactionDate", static: false, private: false, access: { has: function (obj) { return "transactionDate" in obj; }, get: function (obj) { return obj.transactionDate; }, set: function (obj, value) { obj.transactionDate = value; } }, metadata: _metadata }, _transactionDate_initializers, _transactionDate_extraInitializers);
        __esDecorate(null, null, _transactionId_decorators, { kind: "field", name: "transactionId", static: false, private: false, access: { has: function (obj) { return "transactionId" in obj; }, get: function (obj) { return obj.transactionId; }, set: function (obj, value) { obj.transactionId = value; } }, metadata: _metadata }, _transactionId_initializers, _transactionId_extraInitializers);
        __esDecorate(null, null, _status_decorators, { kind: "field", name: "status", static: false, private: false, access: { has: function (obj) { return "status" in obj; }, get: function (obj) { return obj.status; }, set: function (obj, value) { obj.status = value; } }, metadata: _metadata }, _status_initializers, _status_extraInitializers);
        __esDecorate(null, null, _reviewedBy_decorators, { kind: "field", name: "reviewedBy", static: false, private: false, access: { has: function (obj) { return "reviewedBy" in obj; }, get: function (obj) { return obj.reviewedBy; }, set: function (obj, value) { obj.reviewedBy = value; } }, metadata: _metadata }, _reviewedBy_initializers, _reviewedBy_extraInitializers);
        __esDecorate(null, null, _reviewedAt_decorators, { kind: "field", name: "reviewedAt", static: false, private: false, access: { has: function (obj) { return "reviewedAt" in obj; }, get: function (obj) { return obj.reviewedAt; }, set: function (obj, value) { obj.reviewedAt = value; } }, metadata: _metadata }, _reviewedAt_initializers, _reviewedAt_extraInitializers);
        __esDecorate(null, null, _reviewNote_decorators, { kind: "field", name: "reviewNote", static: false, private: false, access: { has: function (obj) { return "reviewNote" in obj; }, get: function (obj) { return obj.reviewNote; }, set: function (obj, value) { obj.reviewNote = value; } }, metadata: _metadata }, _reviewNote_initializers, _reviewNote_extraInitializers);
        __esDecorate(null, null, _notes_decorators, { kind: "field", name: "notes", static: false, private: false, access: { has: function (obj) { return "notes" in obj; }, get: function (obj) { return obj.notes; }, set: function (obj, value) { obj.notes = value; } }, metadata: _metadata }, _notes_initializers, _notes_extraInitializers);
        __esDecorate(null, null, _expiredAt_decorators, { kind: "field", name: "expiredAt", static: false, private: false, access: { has: function (obj) { return "expiredAt" in obj; }, get: function (obj) { return obj.expiredAt; }, set: function (obj, value) { obj.expiredAt = value; } }, metadata: _metadata }, _expiredAt_initializers, _expiredAt_extraInitializers);
        __esDecorate(null, null, _createdAt_decorators, { kind: "field", name: "createdAt", static: false, private: false, access: { has: function (obj) { return "createdAt" in obj; }, get: function (obj) { return obj.createdAt; }, set: function (obj, value) { obj.createdAt = value; } }, metadata: _metadata }, _createdAt_initializers, _createdAt_extraInitializers);
        __esDecorate(null, null, _updatedAt_decorators, { kind: "field", name: "updatedAt", static: false, private: false, access: { has: function (obj) { return "updatedAt" in obj; }, get: function (obj) { return obj.updatedAt; }, set: function (obj, value) { obj.updatedAt = value; } }, metadata: _metadata }, _updatedAt_initializers, _updatedAt_extraInitializers);
        __esDecorate(null, null, _captain_decorators, { kind: "field", name: "captain", static: false, private: false, access: { has: function (obj) { return "captain" in obj; }, get: function (obj) { return obj.captain; }, set: function (obj, value) { obj.captain = value; } }, metadata: _metadata }, _captain_initializers, _captain_extraInitializers);
        __esDecorate(null, null, _orders_decorators, { kind: "field", name: "orders", static: false, private: false, access: { has: function (obj) { return "orders" in obj; }, get: function (obj) { return obj.orders; }, set: function (obj, value) { obj.orders = value; } }, metadata: _metadata }, _orders_initializers, _orders_extraInitializers);
        __esDecorate(null, _classDescriptor = { value: _classThis }, _classDecorators, { kind: "class", name: _classThis.name, metadata: _metadata }, null, _classExtraInitializers);
        Subscription = _classThis = _classDescriptor.value;
        if (_metadata) Object.defineProperty(_classThis, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        __runInitializers(_classThis, _classExtraInitializers);
    })();
    return Subscription = _classThis;
}();
exports.Subscription = Subscription;
