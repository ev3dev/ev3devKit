/*
 * ev3devKit - ev3dev toolkit for LEGO MINDSTORMS EV3
 *
 * Copyright 2015 David Lechner <david@lechnology.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston,
 * MA 02110-1301, USA.
 */

[CCode (gir_namespace = "Ev3devKit", gir_version = "0.5")]
[GIR (name = "")]
namespace Ev3devKit.Devices {
    /**
     * The polarity of a motor. In other words, which direction of rotation is
     * positive.
     *
     * The direction of rotation (clockwise or counter-clockwise) is determined
     * by viewing the motor with the shaft end facing you.
     */
    public enum MotorPolarity {
        /**
         * Clockwise is considered the positive direction.
         */
        NORMAL,
        /**
         * Counter-clockwise is considered the positive direction.
         */
        INVERTED;

        /**
         * Converts the polarity to the value for writing to sysfs attributes.
         */
        internal string to_string () {
            switch (this) {
            case MotorPolarity.NORMAL:
                return "normal";
            case MotorPolarity.INVERTED:
                return "inverted";
            default:
                critical ("Unknown MotorPolarity");
                return "error";
            }
        }

        /**
         * Converts the polarity from the value read from a sysfs attribute.
         */
        internal static MotorPolarity from_string (string polarity) {
            switch (polarity) {
            case "normal":
                return MotorPolarity.NORMAL;
            case "inverted":
                return MotorPolarity.INVERTED;
            default:
                critical ("Unknown MotorPolarity");
                return (MotorPolarity)(-1);
            }
        }
    }
}