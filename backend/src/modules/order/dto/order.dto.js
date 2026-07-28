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
exports.CancelOrderDto = exports.RateOrderDto = exports.UpdateOrderDto = exports.CreateOrderDto = void 0;
var class_validator_1 = require("class-validator");
var swagger_1 = require("@nestjs/swagger");
var CreateOrderDto = function () {
    var _a;
    var _pickupAddress_decorators;
    var _pickupAddress_initializers = [];
    var _pickupAddress_extraInitializers = [];
    var _pickupLatitude_decorators;
    var _pickupLatitude_initializers = [];
    var _pickupLatitude_extraInitializers = [];
    var _pickupLongitude_decorators;
    var _pickupLongitude_initializers = [];
    var _pickupLongitude_extraInitializers = [];
    var _deliveryAddress_decorators;
    var _deliveryAddress_initializers = [];
    var _deliveryAddress_extraInitializers = [];
    var _deliveryLatitude_decorators;
    var _deliveryLatitude_initializers = [];
    var _deliveryLatitude_extraInitializers = [];
    var _deliveryLongitude_decorators;
    var _deliveryLongitude_initializers = [];
    var _deliveryLongitude_extraInitializers = [];
    var _itemDescription_decorators;
    var _itemDescription_initializers = [];
    var _itemDescription_extraInitializers = [];
    var _itemWeight_decorators;
    var _itemWeight_initializers = [];
    var _itemWeight_extraInitializers = [];
    var _itemValue_decorators;
    var _itemValue_initializers = [];
    var _itemValue_extraInitializers = [];
    var _pickupInstructions_decorators;
    var _pickupInstructions_initializers = [];
    var _pickupInstructions_extraInitializers = [];
    var _deliveryInstructions_decorators;
    var _deliveryInstructions_initializers = [];
    var _deliveryInstructions_extraInitializers = [];
    var _mapsInstructions_decorators;
    var _mapsInstructions_initializers = [];
    var _mapsInstructions_extraInitializers = [];
    var _totalPrice_decorators;
    var _totalPrice_initializers = [];
    var _totalPrice_extraInitializers = [];
    var _deliveryFee_decorators;
    var _deliveryFee_initializers = [];
    var _deliveryFee_extraInitializers = [];
    var _duration_decorators;
    var _duration_initializers = [];
    var _duration_extraInitializers = [];
    var _notes_decorators;
    var _notes_initializers = [];
    var _notes_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CreateOrderDto() {
                this.pickupAddress = __runInitializers(this, _pickupAddress_initializers, void 0);
                this.pickupLatitude = (__runInitializers(this, _pickupAddress_extraInitializers), __runInitializers(this, _pickupLatitude_initializers, void 0));
                this.pickupLongitude = (__runInitializers(this, _pickupLatitude_extraInitializers), __runInitializers(this, _pickupLongitude_initializers, void 0));
                this.deliveryAddress = (__runInitializers(this, _pickupLongitude_extraInitializers), __runInitializers(this, _deliveryAddress_initializers, void 0));
                this.deliveryLatitude = (__runInitializers(this, _deliveryAddress_extraInitializers), __runInitializers(this, _deliveryLatitude_initializers, void 0));
                this.deliveryLongitude = (__runInitializers(this, _deliveryLatitude_extraInitializers), __runInitializers(this, _deliveryLongitude_initializers, void 0));
                this.itemDescription = (__runInitializers(this, _deliveryLongitude_extraInitializers), __runInitializers(this, _itemDescription_initializers, void 0));
                this.itemWeight = (__runInitializers(this, _itemDescription_extraInitializers), __runInitializers(this, _itemWeight_initializers, void 0));
                this.itemValue = (__runInitializers(this, _itemWeight_extraInitializers), __runInitializers(this, _itemValue_initializers, void 0));
                this.pickupInstructions = (__runInitializers(this, _itemValue_extraInitializers), __runInitializers(this, _pickupInstructions_initializers, void 0));
                this.deliveryInstructions = (__runInitializers(this, _pickupInstructions_extraInitializers), __runInitializers(this, _deliveryInstructions_initializers, void 0));
                this.mapsInstructions = (__runInitializers(this, _deliveryInstructions_extraInitializers), __runInitializers(this, _mapsInstructions_initializers, void 0));
                this.totalPrice = (__runInitializers(this, _mapsInstructions_extraInitializers), __runInitializers(this, _totalPrice_initializers, void 0));
                this.deliveryFee = (__runInitializers(this, _totalPrice_extraInitializers), __runInitializers(this, _deliveryFee_initializers, void 0));
                this.duration = (__runInitializers(this, _deliveryFee_extraInitializers), __runInitializers(this, _duration_initializers, void 0));
                this.notes = (__runInitializers(this, _duration_extraInitializers), __runInitializers(this, _notes_initializers, void 0));
                __runInitializers(this, _notes_extraInitializers);
            }
            return CreateOrderDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _pickupAddress_decorators = [(0, swagger_1.ApiProperty)({ description: 'Pickup address' }), (0, class_validator_1.IsString)()];
            _pickupLatitude_decorators = [(0, swagger_1.ApiProperty)({ description: 'Pickup latitude' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(-90), (0, class_validator_1.Max)(90)];
            _pickupLongitude_decorators = [(0, swagger_1.ApiProperty)({ description: 'Pickup longitude' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(-180), (0, class_validator_1.Max)(180)];
            _deliveryAddress_decorators = [(0, swagger_1.ApiProperty)({ description: 'Delivery address' }), (0, class_validator_1.IsString)()];
            _deliveryLatitude_decorators = [(0, swagger_1.ApiProperty)({ description: 'Delivery latitude' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(-90), (0, class_validator_1.Max)(90)];
            _deliveryLongitude_decorators = [(0, swagger_1.ApiProperty)({ description: 'Delivery longitude' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(-180), (0, class_validator_1.Max)(180)];
            _itemDescription_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Item description' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _itemWeight_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Item weight' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0), (0, class_validator_1.IsOptional)()];
            _itemValue_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Item value' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0), (0, class_validator_1.IsOptional)()];
            _pickupInstructions_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Pickup instructions' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _deliveryInstructions_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Delivery instructions' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _mapsInstructions_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Maps instructions' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _totalPrice_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Total price' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0), (0, class_validator_1.IsOptional)()];
            _deliveryFee_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Delivery fee' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0), (0, class_validator_1.IsOptional)()];
            _duration_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Estimated duration in minutes' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0), (0, class_validator_1.IsOptional)()];
            _notes_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Additional notes' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _pickupAddress_decorators, { kind: "field", name: "pickupAddress", static: false, private: false, access: { has: function (obj) { return "pickupAddress" in obj; }, get: function (obj) { return obj.pickupAddress; }, set: function (obj, value) { obj.pickupAddress = value; } }, metadata: _metadata }, _pickupAddress_initializers, _pickupAddress_extraInitializers);
            __esDecorate(null, null, _pickupLatitude_decorators, { kind: "field", name: "pickupLatitude", static: false, private: false, access: { has: function (obj) { return "pickupLatitude" in obj; }, get: function (obj) { return obj.pickupLatitude; }, set: function (obj, value) { obj.pickupLatitude = value; } }, metadata: _metadata }, _pickupLatitude_initializers, _pickupLatitude_extraInitializers);
            __esDecorate(null, null, _pickupLongitude_decorators, { kind: "field", name: "pickupLongitude", static: false, private: false, access: { has: function (obj) { return "pickupLongitude" in obj; }, get: function (obj) { return obj.pickupLongitude; }, set: function (obj, value) { obj.pickupLongitude = value; } }, metadata: _metadata }, _pickupLongitude_initializers, _pickupLongitude_extraInitializers);
            __esDecorate(null, null, _deliveryAddress_decorators, { kind: "field", name: "deliveryAddress", static: false, private: false, access: { has: function (obj) { return "deliveryAddress" in obj; }, get: function (obj) { return obj.deliveryAddress; }, set: function (obj, value) { obj.deliveryAddress = value; } }, metadata: _metadata }, _deliveryAddress_initializers, _deliveryAddress_extraInitializers);
            __esDecorate(null, null, _deliveryLatitude_decorators, { kind: "field", name: "deliveryLatitude", static: false, private: false, access: { has: function (obj) { return "deliveryLatitude" in obj; }, get: function (obj) { return obj.deliveryLatitude; }, set: function (obj, value) { obj.deliveryLatitude = value; } }, metadata: _metadata }, _deliveryLatitude_initializers, _deliveryLatitude_extraInitializers);
            __esDecorate(null, null, _deliveryLongitude_decorators, { kind: "field", name: "deliveryLongitude", static: false, private: false, access: { has: function (obj) { return "deliveryLongitude" in obj; }, get: function (obj) { return obj.deliveryLongitude; }, set: function (obj, value) { obj.deliveryLongitude = value; } }, metadata: _metadata }, _deliveryLongitude_initializers, _deliveryLongitude_extraInitializers);
            __esDecorate(null, null, _itemDescription_decorators, { kind: "field", name: "itemDescription", static: false, private: false, access: { has: function (obj) { return "itemDescription" in obj; }, get: function (obj) { return obj.itemDescription; }, set: function (obj, value) { obj.itemDescription = value; } }, metadata: _metadata }, _itemDescription_initializers, _itemDescription_extraInitializers);
            __esDecorate(null, null, _itemWeight_decorators, { kind: "field", name: "itemWeight", static: false, private: false, access: { has: function (obj) { return "itemWeight" in obj; }, get: function (obj) { return obj.itemWeight; }, set: function (obj, value) { obj.itemWeight = value; } }, metadata: _metadata }, _itemWeight_initializers, _itemWeight_extraInitializers);
            __esDecorate(null, null, _itemValue_decorators, { kind: "field", name: "itemValue", static: false, private: false, access: { has: function (obj) { return "itemValue" in obj; }, get: function (obj) { return obj.itemValue; }, set: function (obj, value) { obj.itemValue = value; } }, metadata: _metadata }, _itemValue_initializers, _itemValue_extraInitializers);
            __esDecorate(null, null, _pickupInstructions_decorators, { kind: "field", name: "pickupInstructions", static: false, private: false, access: { has: function (obj) { return "pickupInstructions" in obj; }, get: function (obj) { return obj.pickupInstructions; }, set: function (obj, value) { obj.pickupInstructions = value; } }, metadata: _metadata }, _pickupInstructions_initializers, _pickupInstructions_extraInitializers);
            __esDecorate(null, null, _deliveryInstructions_decorators, { kind: "field", name: "deliveryInstructions", static: false, private: false, access: { has: function (obj) { return "deliveryInstructions" in obj; }, get: function (obj) { return obj.deliveryInstructions; }, set: function (obj, value) { obj.deliveryInstructions = value; } }, metadata: _metadata }, _deliveryInstructions_initializers, _deliveryInstructions_extraInitializers);
            __esDecorate(null, null, _mapsInstructions_decorators, { kind: "field", name: "mapsInstructions", static: false, private: false, access: { has: function (obj) { return "mapsInstructions" in obj; }, get: function (obj) { return obj.mapsInstructions; }, set: function (obj, value) { obj.mapsInstructions = value; } }, metadata: _metadata }, _mapsInstructions_initializers, _mapsInstructions_extraInitializers);
            __esDecorate(null, null, _totalPrice_decorators, { kind: "field", name: "totalPrice", static: false, private: false, access: { has: function (obj) { return "totalPrice" in obj; }, get: function (obj) { return obj.totalPrice; }, set: function (obj, value) { obj.totalPrice = value; } }, metadata: _metadata }, _totalPrice_initializers, _totalPrice_extraInitializers);
            __esDecorate(null, null, _deliveryFee_decorators, { kind: "field", name: "deliveryFee", static: false, private: false, access: { has: function (obj) { return "deliveryFee" in obj; }, get: function (obj) { return obj.deliveryFee; }, set: function (obj, value) { obj.deliveryFee = value; } }, metadata: _metadata }, _deliveryFee_initializers, _deliveryFee_extraInitializers);
            __esDecorate(null, null, _duration_decorators, { kind: "field", name: "duration", static: false, private: false, access: { has: function (obj) { return "duration" in obj; }, get: function (obj) { return obj.duration; }, set: function (obj, value) { obj.duration = value; } }, metadata: _metadata }, _duration_initializers, _duration_extraInitializers);
            __esDecorate(null, null, _notes_decorators, { kind: "field", name: "notes", static: false, private: false, access: { has: function (obj) { return "notes" in obj; }, get: function (obj) { return obj.notes; }, set: function (obj, value) { obj.notes = value; } }, metadata: _metadata }, _notes_initializers, _notes_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CreateOrderDto = CreateOrderDto;
var UpdateOrderDto = function () {
    var _a;
    var _pickupInstructions_decorators;
    var _pickupInstructions_initializers = [];
    var _pickupInstructions_extraInitializers = [];
    var _deliveryInstructions_decorators;
    var _deliveryInstructions_initializers = [];
    var _deliveryInstructions_extraInitializers = [];
    var _mapsInstructions_decorators;
    var _mapsInstructions_initializers = [];
    var _mapsInstructions_extraInitializers = [];
    var _notes_decorators;
    var _notes_initializers = [];
    var _notes_extraInitializers = [];
    var _totalPrice_decorators;
    var _totalPrice_initializers = [];
    var _totalPrice_extraInitializers = [];
    var _deliveryFee_decorators;
    var _deliveryFee_initializers = [];
    var _deliveryFee_extraInitializers = [];
    return _a = /** @class */ (function () {
            function UpdateOrderDto() {
                this.pickupInstructions = __runInitializers(this, _pickupInstructions_initializers, void 0);
                this.deliveryInstructions = (__runInitializers(this, _pickupInstructions_extraInitializers), __runInitializers(this, _deliveryInstructions_initializers, void 0));
                this.mapsInstructions = (__runInitializers(this, _deliveryInstructions_extraInitializers), __runInitializers(this, _mapsInstructions_initializers, void 0));
                this.notes = (__runInitializers(this, _mapsInstructions_extraInitializers), __runInitializers(this, _notes_initializers, void 0));
                this.totalPrice = (__runInitializers(this, _notes_extraInitializers), __runInitializers(this, _totalPrice_initializers, void 0));
                this.deliveryFee = (__runInitializers(this, _totalPrice_extraInitializers), __runInitializers(this, _deliveryFee_initializers, void 0));
                __runInitializers(this, _deliveryFee_extraInitializers);
            }
            return UpdateOrderDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _pickupInstructions_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Pickup instructions' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _deliveryInstructions_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Delivery instructions' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _mapsInstructions_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Maps instructions' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _notes_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Notes' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            _totalPrice_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Total price' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0), (0, class_validator_1.IsOptional)()];
            _deliveryFee_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Delivery fee' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(0), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _pickupInstructions_decorators, { kind: "field", name: "pickupInstructions", static: false, private: false, access: { has: function (obj) { return "pickupInstructions" in obj; }, get: function (obj) { return obj.pickupInstructions; }, set: function (obj, value) { obj.pickupInstructions = value; } }, metadata: _metadata }, _pickupInstructions_initializers, _pickupInstructions_extraInitializers);
            __esDecorate(null, null, _deliveryInstructions_decorators, { kind: "field", name: "deliveryInstructions", static: false, private: false, access: { has: function (obj) { return "deliveryInstructions" in obj; }, get: function (obj) { return obj.deliveryInstructions; }, set: function (obj, value) { obj.deliveryInstructions = value; } }, metadata: _metadata }, _deliveryInstructions_initializers, _deliveryInstructions_extraInitializers);
            __esDecorate(null, null, _mapsInstructions_decorators, { kind: "field", name: "mapsInstructions", static: false, private: false, access: { has: function (obj) { return "mapsInstructions" in obj; }, get: function (obj) { return obj.mapsInstructions; }, set: function (obj, value) { obj.mapsInstructions = value; } }, metadata: _metadata }, _mapsInstructions_initializers, _mapsInstructions_extraInitializers);
            __esDecorate(null, null, _notes_decorators, { kind: "field", name: "notes", static: false, private: false, access: { has: function (obj) { return "notes" in obj; }, get: function (obj) { return obj.notes; }, set: function (obj, value) { obj.notes = value; } }, metadata: _metadata }, _notes_initializers, _notes_extraInitializers);
            __esDecorate(null, null, _totalPrice_decorators, { kind: "field", name: "totalPrice", static: false, private: false, access: { has: function (obj) { return "totalPrice" in obj; }, get: function (obj) { return obj.totalPrice; }, set: function (obj, value) { obj.totalPrice = value; } }, metadata: _metadata }, _totalPrice_initializers, _totalPrice_extraInitializers);
            __esDecorate(null, null, _deliveryFee_decorators, { kind: "field", name: "deliveryFee", static: false, private: false, access: { has: function (obj) { return "deliveryFee" in obj; }, get: function (obj) { return obj.deliveryFee; }, set: function (obj, value) { obj.deliveryFee = value; } }, metadata: _metadata }, _deliveryFee_initializers, _deliveryFee_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.UpdateOrderDto = UpdateOrderDto;
var RateOrderDto = function () {
    var _a;
    var _rating_decorators;
    var _rating_initializers = [];
    var _rating_extraInitializers = [];
    var _review_decorators;
    var _review_initializers = [];
    var _review_extraInitializers = [];
    return _a = /** @class */ (function () {
            function RateOrderDto() {
                this.rating = __runInitializers(this, _rating_initializers, void 0);
                this.review = (__runInitializers(this, _rating_extraInitializers), __runInitializers(this, _review_initializers, void 0));
                __runInitializers(this, _review_extraInitializers);
            }
            return RateOrderDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _rating_decorators = [(0, swagger_1.ApiProperty)({ description: 'Rating (1-5)' }), (0, class_validator_1.IsNumber)(), (0, class_validator_1.Min)(1), (0, class_validator_1.Max)(5)];
            _review_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Review text' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _rating_decorators, { kind: "field", name: "rating", static: false, private: false, access: { has: function (obj) { return "rating" in obj; }, get: function (obj) { return obj.rating; }, set: function (obj, value) { obj.rating = value; } }, metadata: _metadata }, _rating_initializers, _rating_extraInitializers);
            __esDecorate(null, null, _review_decorators, { kind: "field", name: "review", static: false, private: false, access: { has: function (obj) { return "review" in obj; }, get: function (obj) { return obj.review; }, set: function (obj, value) { obj.review = value; } }, metadata: _metadata }, _review_initializers, _review_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.RateOrderDto = RateOrderDto;
var CancelOrderDto = function () {
    var _a;
    var _reason_decorators;
    var _reason_initializers = [];
    var _reason_extraInitializers = [];
    return _a = /** @class */ (function () {
            function CancelOrderDto() {
                this.reason = __runInitializers(this, _reason_initializers, void 0);
                __runInitializers(this, _reason_extraInitializers);
            }
            return CancelOrderDto;
        }()),
        (function () {
            var _metadata = typeof Symbol === "function" && Symbol.metadata ? Object.create(null) : void 0;
            _reason_decorators = [(0, swagger_1.ApiPropertyOptional)({ description: 'Cancel reason' }), (0, class_validator_1.IsString)(), (0, class_validator_1.IsOptional)()];
            __esDecorate(null, null, _reason_decorators, { kind: "field", name: "reason", static: false, private: false, access: { has: function (obj) { return "reason" in obj; }, get: function (obj) { return obj.reason; }, set: function (obj, value) { obj.reason = value; } }, metadata: _metadata }, _reason_initializers, _reason_extraInitializers);
            if (_metadata) Object.defineProperty(_a, Symbol.metadata, { enumerable: true, configurable: true, writable: true, value: _metadata });
        })(),
        _a;
}();
exports.CancelOrderDto = CancelOrderDto;
