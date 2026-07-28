"use strict";
var __extends = (this && this.__extends) || (function () {
    var extendStatics = function (d, b) {
        extendStatics = Object.setPrototypeOf ||
            ({ __proto__: [] } instanceof Array && function (d, b) { d.__proto__ = b; }) ||
            function (d, b) { for (var p in b) if (Object.prototype.hasOwnProperty.call(b, p)) d[p] = b[p]; };
        return extendStatics(d, b);
    };
    return function (d, b) {
        if (typeof b !== "function" && b !== null)
            throw new TypeError("Class extends value " + String(b) + " is not a constructor or null");
        extendStatics(d, b);
        function __() { this.constructor = d; }
        d.prototype = b === null ? Object.create(b) : (__.prototype = b.prototype, new __());
    };
})();
Object.defineProperty(exports, "__esModule", { value: true });
exports.FreezeException = exports.PaymentException = exports.CustomException = void 0;
var common_1 = require("@nestjs/common");
var CustomException = /** @class */ (function (_super) {
    __extends(CustomException, _super);
    function CustomException(status, message, errors) {
        var _this = _super.call(this, { status: status, message: message, errors: errors }, status) || this;
        _this.errors = errors;
        return _this;
    }
    return CustomException;
}(common_1.HttpException));
exports.CustomException = CustomException;
var PaymentException = /** @class */ (function (_super) {
    __extends(PaymentException, _super);
    function PaymentException(message, errors) {
        return _super.call(this, common_1.HttpStatus.PAYMENT_REQUIRED, message, errors) || this;
    }
    return PaymentException;
}(CustomException));
exports.PaymentException = PaymentException;
var FreezeException = /** @class */ (function (_super) {
    __extends(FreezeException, _super);
    function FreezeException(message, errors) {
        return _super.call(this, common_1.HttpStatus.LOCKED, message, errors) || this;
    }
    return FreezeException;
}(CustomException));
exports.FreezeException = FreezeException;
