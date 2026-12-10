import { describe, it, expect } from "vitest";

import {
    add,
    subtract,
    multiply,
    divide
} from "../src/utils/calculator.js";

describe("Calculator Unit Tests", () => {

    it("should add two numbers", () => {
        expect(add(5, 3)).toBe(8);
    });

    it("should subtract two numbers", () => {
        expect(subtract(5, 3)).toBe(2);
    });

    it("should multiply two numbers", () => {
        expect(multiply(5, 3)).toBe(15);
    });

    it("should divide two numbers", () => {
        expect(divide(10, 2)).toBe(5);
    });

    it("should throw error when dividing by zero", () => {
        expect(() => divide(10, 0))
            .toThrow("Cannot divide by zero");
    });

});