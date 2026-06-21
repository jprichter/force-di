/**
 * Copyright (c) 2018, Andrew Fawcett
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without modification,
 *   are permitted provided that the following conditions are met:
 *
 * - Redistributions of source code must retain the above copyright notice,
 *      this list of conditions and the following disclaimer.
 * - Redistributions in binary form must reproduce the above copyright notice,
 *      this list of conditions and the following disclaimer in the documentation
 *      and/or other materials provided with the distribution.
 * - Neither the name of the Andrew Fawcett, nor the names of its contributors
 *      may be used to endorse or promote products derived from this software without
 *      specific prior written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
 *  ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
 *  OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
 *  THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
 *  EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
 *  OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
 *  OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
 *  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
**/

@IsTest
@SuppressWarnings('PMD.ApexUnitTestClassShouldHaveRunAs, PMD.ClassNamingConventions, PMD.NcssCount, PMD.NcssMethodCount')
private class di_BindingParamTest {

    @IsTest
    private static void givenNullInputWhenGetParameterThenGetNullValue() {

        Map<String, Object> inputs = null;

        di_BindingParam.Request request;
        di_BindingParam.Response response;

        Test.startTest();

        di_BindingParam.parameters = inputs;

        request = new di_BindingParam.Request();
        request.paramName = 'foo';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(null, response.longValue, 'givenNullInputWhenGetParameterThenGetNullValue: expected response.longValue to equal null (assertion 1)');
        System.assertEquals(null, response.decimalValue, 'givenNullInputWhenGetParameterThenGetNullValue: expected response.decimalValue to equal null (assertion 2)');
        System.assertEquals(null, response.stringValue, 'givenNullInputWhenGetParameterThenGetNullValue: expected response.stringValue to equal null (assertion 3)');
        System.assertEquals(null, response.booleanValue, 'givenNullInputWhenGetParameterThenGetNullValue: expected response.booleanValue to equal null (assertion 4)');
        System.assertEquals(null, response.dateValue, 'givenNullInputWhenGetParameterThenGetNullValue: expected response.dateValue to equal null (assertion 5)');
        System.assertEquals(null, response.dateTimeValue, 'givenNullInputWhenGetParameterThenGetNullValue: expected response.dateTimeValue to equal null (assertion 6)');

        System.assertEquals(0, response.longValues.size(), 'givenNullInputWhenGetParameterThenGetNullValue: expected response.longValues.size() to equal 0 (assertion 7)');
        System.assertEquals(0, response.decimalValues.size(), 'givenNullInputWhenGetParameterThenGetNullValue: expected response.decimalValues.size() to equal 0 (assertion 8)');
        System.assertEquals(0, response.stringValues.size(), 'givenNullInputWhenGetParameterThenGetNullValue: expected response.stringValues.size() to equal 0 (assertion 9)');
        System.assertEquals(0, response.booleanValues.size(), 'givenNullInputWhenGetParameterThenGetNullValue: expected response.booleanValues.size() to equal 0 (assertion 10)');
        System.assertEquals(0, response.dateValues.size(), 'givenNullInputWhenGetParameterThenGetNullValue: expected response.dateValues.size() to equal 0 (assertion 11)');
        System.assertEquals(0, response.dateTimeValues.size(), 'givenNullInputWhenGetParameterThenGetNullValue: expected response.dateTimeValues.size() to equal 0 (assertion 12)');

        Test.stopTest();

    }

    @IsTest
    private static void givenUnknownKeyWhenGetParameterThenGetNullValue() {

        Map<String, Object> inputs = new Map<String, Object>();

        di_BindingParam.Request request;
        di_BindingParam.Response response;

        Test.startTest();

        di_BindingParam.parameters = inputs;

        request = new di_BindingParam.Request();
        request.paramName = 'foo';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(null, response.longValue, 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.longValue to equal null (assertion 1)');
        System.assertEquals(null, response.decimalValue, 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.decimalValue to equal null (assertion 2)');
        System.assertEquals(null, response.stringValue, 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.stringValue to equal null (assertion 3)');
        System.assertEquals(null, response.booleanValue, 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.booleanValue to equal null (assertion 4)');
        System.assertEquals(null, response.dateValue, 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.dateValue to equal null (assertion 5)');
        System.assertEquals(null, response.dateTimeValue, 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.dateTimeValue to equal null (assertion 6)');

        System.assertEquals(0, response.longValues.size(), 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.longValues.size() to equal 0 (assertion 7)');
        System.assertEquals(0, response.decimalValues.size(), 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.decimalValues.size() to equal 0 (assertion 8)');
        System.assertEquals(0, response.stringValues.size(), 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.stringValues.size() to equal 0 (assertion 9)');
        System.assertEquals(0, response.booleanValues.size(), 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.booleanValues.size() to equal 0 (assertion 10)');
        System.assertEquals(0, response.dateValues.size(), 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.dateValues.size() to equal 0 (assertion 11)');
        System.assertEquals(0, response.dateTimeValues.size(), 'givenUnknownKeyWhenGetParameterThenGetNullValue: expected response.dateTimeValues.size() to equal 0 (assertion 12)');

        Test.stopTest();

    }

    @IsTest
    private static void givenDecimalsWhenGetParameterThenGetValues() {

        Long expectedDateMillisGMT = DateTime.newInstance( 2018, 8, 8, 0, 0, 0 ).getTime();
        Long expectedDateTimeMillisGMT = DateTime.newInstance( 2018, 8, 8, 8, 8, 8 ).getTime();

        Map<String, Object> inputs = new Map<String, Object>{
            'number' => 42,
            'truthy' => 1,
            'falsey' => 0,
            'date' => expectedDateMillisGMT,
            'dateTime' => expectedDateTimeMillisGMT,
            'decimals' => new Decimal[] { 0, 1, 2 }
        };

        di_BindingParam.Request request;
        di_BindingParam.Response response;

        Test.startTest();

        di_BindingParam.parameters = inputs;

        // number

        request = new di_BindingParam.Request();
        request.paramName = 'number';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(42, response.longValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.longValue to equal 42 (assertion 1)');
        System.assertEquals(42.0, response.decimalValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.decimalValue to equal 42.0 (assertion 2)');
        System.assertEquals('42', response.stringValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.stringValue to equal \'42\' (assertion 3)');
        System.assertEquals(true, response.booleanValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 4)');
        System.assertEquals(DateTime.newInstance(42).date(), response.dateValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateValue to equal DateTime.newInstance(42).date() (assertion 5)');
        System.assertEquals(DateTime.newInstance(42), response.dateTimeValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal DateTime.newInstance(42) (assertion 6)');

        // truthy

        request = new di_BindingParam.Request();
        request.paramName = 'truthy';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(1, response.longValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.longValue to equal 1 (assertion 7)');
        System.assertEquals(1.0, response.decimalValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.decimalValue to equal 1.0 (assertion 8)');
        System.assertEquals('1', response.stringValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.stringValue to equal \'1\' (assertion 9)');
        System.assertEquals(true, response.booleanValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 10)');
        System.assertEquals(DateTime.newInstance(1).date(), response.dateValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateValue to equal DateTime.newInstance(1).date() (assertion 11)');
        System.assertEquals(DateTime.newInstance(1), response.dateTimeValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal DateTime.newInstance(1) (assertion 12)');

        // falsey

        request = new di_BindingParam.Request();
        request.paramName = 'falsey';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(0, response.longValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.longValue to equal 0 (assertion 13)');
        System.assertEquals(0, response.decimalValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.decimalValue to equal 0 (assertion 14)');
        System.assertEquals('0', response.stringValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.stringValue to equal \'0\' (assertion 15)');
        System.assertEquals(false, response.booleanValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.booleanValue to equal false (assertion 16)');
        System.assertEquals(DateTime.newInstance(0).date(), response.dateValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateValue to equal DateTime.newInstance(0).date() (assertion 17)');
        System.assertEquals(DateTime.newInstance(0), response.dateTimeValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal DateTime.newInstance(0) (assertion 18)');

        // date

        request = new di_BindingParam.Request();
        request.paramName = 'date';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(expectedDateMillisGMT, response.longValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.longValue to equal expectedDateMillisGMT (assertion 19)');
        System.assertEquals(expectedDateMillisGMT, response.decimalValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.decimalValue to equal expectedDateMillisGMT (assertion 20)');
        System.assertEquals(String.valueOf( expectedDateMillisGMT ), response.stringValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.stringValue to equal String.valueOf( expectedDateMillisGMT ) (assertion 21)');
        System.assertEquals(true, response.booleanValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 22)');
        System.assert(DateTime.newInstance( expectedDateMillisGMT ).date().isSameDay( response.dateValue ), 'givenDecimalsWhenGetParameterThenGetValues: expected DateTime.newInstance( expectedDateMillisGMT ).date().isSameDay( response.dateValue ) to be true (assertion 23)');
        System.assertEquals(DateTime.newInstance( expectedDateMillisGMT ), response.dateTimeValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal DateTime.newInstance( expectedDateMillisGMT ) (assertion 24)');

        // dateTime

        request = new di_BindingParam.Request();
        request.paramName = 'dateTime';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(expectedDateTimeMillisGMT, response.longValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.longValue to equal expectedDateTimeMillisGMT (assertion 25)');
        System.assertEquals(expectedDateTimeMillisGMT, response.decimalValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.decimalValue to equal expectedDateTimeMillisGMT (assertion 26)');
        System.assertEquals(String.valueOf( expectedDateTimeMillisGMT ), response.stringValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.stringValue to equal String.valueOf( expectedDateTimeMillisGMT ) (assertion 27)');
        System.assertEquals(true, response.booleanValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 28)');
        System.assert(DateTime.newInstance( expectedDateTimeMillisGMT ).date().isSameDay( response.dateValue ), 'givenDecimalsWhenGetParameterThenGetValues: expected DateTime.newInstance( expectedDateTimeMillisGMT ).date().isSameDay( response.dateValue ) to be true (assertion 29)');
        System.assertEquals(DateTime.newInstance( expectedDateTimeMillisGMT ), response.dateTimeValue, 'givenDecimalsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal DateTime.newInstance( expectedDateTimeMillisGMT ) (assertion 30)');

        // decimals

        request = new di_BindingParam.Request();
        request.paramName = 'decimals';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(3, response.decimalValues.size(), 'givenDecimalsWhenGetParameterThenGetValues: expected response.decimalValues.size() to equal 3 (assertion 31)');
        System.assertEquals(response.decimalValue, response.decimalValues[0], 'givenDecimalsWhenGetParameterThenGetValues: expected response.decimalValues[0] to equal response.decimalValue (assertion 32)');

        Test.stopTest();

    }

    @IsTest
    private static void givenStringsWhenGetParameterThenGetValues() {

        TimeZone userTimeZone = UserInfo.getTimeZone();
        DateTime testDateTime = DateTime.newInstance(2018,8,8,8,8,8);
        Long offsetMillis = userTimeZone.getOffset( testDateTime );
        Long offsetHours = offsetMillis / ( 1000 * 60 * 60 );
        String offset = ( offsetHours > 0 ? '+' + offsetHours : '' + offsetHours );
        String dateFormat = 'yyyy-MM-dd';
        String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss' + offset;

        Map<String, Object> inputs = new Map<String, Object>{
            'text' => 'Quick brown fox',
            'number' => '42',
            'truthy' => 'true',
            'falsey' => 'false',
            'date' => testDateTime.format( dateFormat ),
            'dateTime' => testDateTime.format( dateTimeFormat ),
            'strings' => new String[] { 'apple', '1', null }
        };

        di_BindingParam.Request request;
        di_BindingParam.Response response;

        Test.startTest();

        di_BindingParam.parameters = inputs;

        // text

        request = new di_BindingParam.Request();
        request.paramName = 'text';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(null, response.longValue, 'givenStringsWhenGetParameterThenGetValues: expected response.longValue to equal null (assertion 1)');
        System.assertEquals(null, response.decimalValue, 'givenStringsWhenGetParameterThenGetValues: expected response.decimalValue to equal null (assertion 2)');
        System.assertEquals(inputs.get('text'), response.stringValue, 'givenStringsWhenGetParameterThenGetValues: expected response.stringValue to equal inputs.get(\'text\') (assertion 3)');
        System.assertEquals(false, response.booleanValue, 'givenStringsWhenGetParameterThenGetValues: expected response.booleanValue to equal false (assertion 4)');
        System.assertEquals(null, response.dateValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateValue to equal null (assertion 5)');
        System.assertEquals(null, response.dateTimeValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal null (assertion 6)');

        // number

        request = new di_BindingParam.Request();
        request.paramName = 'number';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(42, response.longValue, 'givenStringsWhenGetParameterThenGetValues: expected response.longValue to equal 42 (assertion 7)');
        System.assertEquals(42.0, response.decimalValue, 'givenStringsWhenGetParameterThenGetValues: expected response.decimalValue to equal 42.0 (assertion 8)');
        System.assertEquals(inputs.get('number'), response.stringValue, 'givenStringsWhenGetParameterThenGetValues: expected response.stringValue to equal inputs.get(\'number\') (assertion 9)');
        System.assertEquals(false, response.booleanValue, 'givenStringsWhenGetParameterThenGetValues: expected response.booleanValue to equal false (assertion 10)');
        System.assertEquals(null, response.dateValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateValue to equal null (assertion 11)');
        System.assertEquals(null, response.dateTimeValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal null (assertion 12)');

        // truthy

        request = new di_BindingParam.Request();
        request.paramName = 'truthy';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(null, response.longValue, 'givenStringsWhenGetParameterThenGetValues: expected response.longValue to equal null (assertion 13)');
        System.assertEquals(null, response.decimalValue, 'givenStringsWhenGetParameterThenGetValues: expected response.decimalValue to equal null (assertion 14)');
        System.assertEquals(inputs.get('truthy'), response.stringValue, 'givenStringsWhenGetParameterThenGetValues: expected response.stringValue to equal inputs.get(\'truthy\') (assertion 15)');
        System.assertEquals(true, response.booleanValue, 'givenStringsWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 16)');
        System.assertEquals(null, response.dateValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateValue to equal null (assertion 17)');
        System.assertEquals(null, response.dateTimeValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal null (assertion 18)');

        // falsey

        request = new di_BindingParam.Request();
        request.paramName = 'falsey';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(null, response.longValue, 'givenStringsWhenGetParameterThenGetValues: expected response.longValue to equal null (assertion 19)');
        System.assertEquals(null, response.decimalValue, 'givenStringsWhenGetParameterThenGetValues: expected response.decimalValue to equal null (assertion 20)');
        System.assertEquals(inputs.get('falsey'), response.stringValue, 'givenStringsWhenGetParameterThenGetValues: expected response.stringValue to equal inputs.get(\'falsey\') (assertion 21)');
        System.assertEquals(false, response.booleanValue, 'givenStringsWhenGetParameterThenGetValues: expected response.booleanValue to equal false (assertion 22)');
        System.assertEquals(null, response.dateValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateValue to equal null (assertion 23)');
        System.assertEquals(null, response.dateTimeValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal null (assertion 24)');

        // date

        request = new di_BindingParam.Request();
        request.paramName = 'date';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(null, response.longValue, 'givenStringsWhenGetParameterThenGetValues: expected response.longValue to equal null (assertion 25)');
        System.assertEquals(null, response.decimalValue, 'givenStringsWhenGetParameterThenGetValues: expected response.decimalValue to equal null (assertion 26)');
        System.assertEquals(inputs.get('date'), response.stringValue, 'givenStringsWhenGetParameterThenGetValues: expected response.stringValue to equal inputs.get(\'date\') (assertion 27)');
        System.assertEquals(false, response.booleanValue, 'givenStringsWhenGetParameterThenGetValues: expected response.booleanValue to equal false (assertion 28)');
        System.assertEquals(testDateTime.date(), response.dateValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateValue to equal testDateTime.date() (assertion 29)');
        System.assertEquals(testDateTime.date(), response.dateTimeValue.dateGmt(), 'givenStringsWhenGetParameterThenGetValues: expected response.dateTimeValue.dateGmt() to equal testDateTime.date() (assertion 30)'); // hours will be zero'ed out

        // dateTime

        request = new di_BindingParam.Request();
        request.paramName = 'dateTime';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(null, response.longValue, 'givenStringsWhenGetParameterThenGetValues: expected response.longValue to equal null (assertion 31)');
        System.assertEquals(null, response.decimalValue, 'givenStringsWhenGetParameterThenGetValues: expected response.decimalValue to equal null (assertion 32)');
        System.assertEquals(inputs.get('dateTime'), response.stringValue, 'givenStringsWhenGetParameterThenGetValues: expected response.stringValue to equal inputs.get(\'dateTime\') (assertion 33)');
        System.assertEquals(false, response.booleanValue, 'givenStringsWhenGetParameterThenGetValues: expected response.booleanValue to equal false (assertion 34)');
        System.assertEquals(testDateTime.date(), response.dateValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateValue to equal testDateTime.date() (assertion 35)');
        System.assertEquals(testDateTime, response.dateTimeValue, 'givenStringsWhenGetParameterThenGetValues: expected response.dateTimeValue to equal testDateTime (assertion 36)');

        // strings

        request = new di_BindingParam.Request();
        request.paramName = 'strings';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(3, response.stringValues.size(), 'givenStringsWhenGetParameterThenGetValues: expected response.stringValues.size() to equal 3 (assertion 37)');
        System.assertEquals(response.stringValue, response.stringValues[0], 'givenStringsWhenGetParameterThenGetValues: expected response.stringValues[0] to equal response.stringValue (assertion 38)');

        Test.stopTest();

    }

    @IsTest
    private static void givenBooleansWhenGetParameterThenGetValues() {

        Map<String, Object> inputs = new Map<String, Object>{
            'truthy' => true,
            'falsey' => false,
            'booleans' => new Boolean[] { true, false }
        };

        di_BindingParam.Request request;
        di_BindingParam.Response response;

        Test.startTest();

        di_BindingParam.parameters = inputs;

        // truthy

        request = new di_BindingParam.Request();
        request.paramName = 'truthy';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(1, response.longValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.longValue to equal 1 (assertion 1)');
        System.assertEquals(1.0, response.decimalValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.decimalValue to equal 1.0 (assertion 2)');
        System.assertEquals('true', response.stringValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.stringValue to equal \'true\' (assertion 3)');
        System.assertEquals(true, response.booleanValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 4)');
        System.assertEquals(null, response.dateValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.dateValue to equal null (assertion 5)');
        System.assertEquals(null, response.dateTimeValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.dateTimeValue to equal null (assertion 6)');

        // falsey

        request = new di_BindingParam.Request();
        request.paramName = 'falsey';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(0, response.longValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.longValue to equal 0 (assertion 7)');
        System.assertEquals(0, response.decimalValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.decimalValue to equal 0 (assertion 8)');
        System.assertEquals('false', response.stringValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.stringValue to equal \'false\' (assertion 9)');
        System.assertEquals(false, response.booleanValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.booleanValue to equal false (assertion 10)');
        System.assertEquals(null, response.dateValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.dateValue to equal null (assertion 11)');
        System.assertEquals(null, response.dateTimeValue, 'givenBooleansWhenGetParameterThenGetValues: expected response.dateTimeValue to equal null (assertion 12)');

        // booleans

        request = new di_BindingParam.Request();
        request.paramName = 'booleans';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(2, response.booleanValues.size(), 'givenBooleansWhenGetParameterThenGetValues: expected response.booleanValues.size() to equal 2 (assertion 13)');
        System.assertEquals(response.booleanValue, response.booleanValues[0], 'givenBooleansWhenGetParameterThenGetValues: expected response.booleanValues[0] to equal response.booleanValue (assertion 14)');

        Test.stopTest();

    }

    @IsTest
    private static void givenDatesWhenGetParameterThenGetValues() {

        Date testDate = Date.today();
        DateTime testDateTime = DateTime.newInstance( testDate.year(), testDate.month(), testDate.day(), 0, 0, 0 );

        Map<String, Object> inputs = new Map<String, Object>{
            'date' => testDate,
            'dates' => new Date[] { testDate, testDate.addDays(1) }
        };

        di_BindingParam.Request request;
        di_BindingParam.Response response;

        Test.startTest();

        di_BindingParam.parameters = inputs;

        // date

        request = new di_BindingParam.Request();
        request.paramName = 'date';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(testDateTime.getTime(), response.longValue, 'givenDatesWhenGetParameterThenGetValues: expected response.longValue to equal testDateTime.getTime() (assertion 1)');
        System.assertEquals(testDateTime.getTime(), response.decimalValue, 'givenDatesWhenGetParameterThenGetValues: expected response.decimalValue to equal testDateTime.getTime() (assertion 2)');
        System.assertEquals(String.valueOf( testDate ), response.stringValue, 'givenDatesWhenGetParameterThenGetValues: expected response.stringValue to equal String.valueOf( testDate ) (assertion 3)');
        System.assertEquals(true, response.booleanValue, 'givenDatesWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 4)');
        System.assertEquals(testDate, response.dateValue, 'givenDatesWhenGetParameterThenGetValues: expected response.dateValue to equal testDate (assertion 5)');
        System.assertEquals(testDateTime, response.dateTimeValue, 'givenDatesWhenGetParameterThenGetValues: expected response.dateTimeValue to equal testDateTime (assertion 6)');

        // dates

        request = new di_BindingParam.Request();
        request.paramName = 'dates';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(2, response.dateValues.size(), 'givenDatesWhenGetParameterThenGetValues: expected response.dateValues.size() to equal 2 (assertion 7)');
        System.assertEquals(response.dateValue, response.dateValues[0], 'givenDatesWhenGetParameterThenGetValues: expected response.dateValues[0] to equal response.dateValue (assertion 8)');

        Test.stopTest();

    }

    @IsTest
    private static void givenDateTimesWhenGetParameterThenGetValues() {

        Date testDate = Date.today();
        DateTime testDateTime = DateTime.newInstance( testDate.year(), testDate.month(), testDate.day(), 0, 0, 0 );

        Map<String, Object> inputs = new Map<String, Object>{
            'dateTime' => testDateTime,
            'dateTimes' => new DateTime[] { testDateTime, testDateTime.addDays(1) }
        };

        di_BindingParam.Request request;
        di_BindingParam.Response response;

        Test.startTest();

        di_BindingParam.parameters = inputs;

        // date

        request = new di_BindingParam.Request();
        request.paramName = 'dateTime';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(testDateTime.getTime(), response.longValue, 'givenDateTimesWhenGetParameterThenGetValues: expected response.longValue to equal testDateTime.getTime() (assertion 1)');
        System.assertEquals(testDateTime.getTime(), response.decimalValue, 'givenDateTimesWhenGetParameterThenGetValues: expected response.decimalValue to equal testDateTime.getTime() (assertion 2)');
        System.assertEquals(String.valueOf( testDateTime ), response.stringValue, 'givenDateTimesWhenGetParameterThenGetValues: expected response.stringValue to equal String.valueOf( testDateTime ) (assertion 3)');
        System.assertEquals(true, response.booleanValue, 'givenDateTimesWhenGetParameterThenGetValues: expected response.booleanValue to equal true (assertion 4)');
        System.assertEquals(testDateTime.date(), response.dateValue, 'givenDateTimesWhenGetParameterThenGetValues: expected response.dateValue to equal testDateTime.date() (assertion 5)');
        System.assertEquals(testDateTime, response.dateTimeValue, 'givenDateTimesWhenGetParameterThenGetValues: expected response.dateTimeValue to equal testDateTime (assertion 6)');

        // dates

        request = new di_BindingParam.Request();
        request.paramName = 'dateTimes';

        response = di_BindingParam.invoke( new di_BindingParam.Request[] { request } )[0];

        System.assertEquals(2, response.dateTimeValues.size(), 'givenDateTimesWhenGetParameterThenGetValues: expected response.dateTimeValues.size() to equal 2 (assertion 7)');
        System.assertEquals(response.dateTimeValue, response.dateTimeValues[0], 'givenDateTimesWhenGetParameterThenGetValues: expected response.dateTimeValues[0] to equal response.dateTimeValue (assertion 8)');

        Test.stopTest();

    }

}