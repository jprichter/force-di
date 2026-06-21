/**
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
/**
 * Modifications:
 * =============
 *  B Anderson : Gettting the overall code-coverage > 75%
 */
@IsTest
@SuppressWarnings('PMD.ApexUnitTestClassShouldHaveRunAs, PMD.ClassNamingConventions')
private with sharing class di_BindingConfigWrapperTest {

    @IsTest
    static void givenBindingWrapperThenExtractAndValidate(){
        // Given
        di_BindingConfigWrapper wrapper = new di_BindingConfigWrapper(
            'QualifiedAPIName'
            , 'DeveloperName'
            , 'NamespacePrefix'
            , 'Type'
            , 'To'
            , 'BindingObject'
            , 'BindingObjectQualifiedApiName'
            , 'BindingObjectAlternate'
            , 10.10
            );
        // Then
        System.assertEquals('QualifiedAPIName', wrapper.QualifiedAPIName, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.QualifiedAPIName to equal \'QualifiedAPIName\' (assertion 1)');
        System.assertEquals('DeveloperName', wrapper.DeveloperName, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.DeveloperName to equal \'DeveloperName\' (assertion 2)');
        System.assertEquals('NamespacePrefix', wrapper.NamespacePrefix, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.NamespacePrefix to equal \'NamespacePrefix\' (assertion 3)');
        System.assertEquals('Type', wrapper.Type, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.Type to equal \'Type\' (assertion 4)');
        System.assertEquals('To', wrapper.To, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.To to equal \'To\' (assertion 5)');
        System.assertEquals('BindingObject', wrapper.BindingObject, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.BindingObject to equal \'BindingObject\' (assertion 6)');
        System.assertEquals('BindingObjectQualifiedApiName', wrapper.BindingObjectQualifiedApiName, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.BindingObjectQualifiedApiName to equal \'BindingObjectQualifiedApiName\' (assertion 7)');
        System.assertEquals('BindingObjectAlternate', wrapper.BindingObjectAlternate, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.BindingObjectAlternate to equal \'BindingObjectAlternate\' (assertion 8)');
        System.assertEquals(10.10, wrapper.BindingSequence, 'givenBindingWrapperThenExtractAndValidate: expected wrapper.BindingSequence to equal 10.10 (assertion 9)');
    }

    @IsTest
    static void givenBindingWrapperWithMDTThenExtractAndValidate(){
        // Given
        di_Binding__mdt bindingConfig = new di_Binding__mdt();
        bindingConfig.QualifiedApiName='QualifiedAPIName';
        bindingConfig.DeveloperName='DeveloperName';
        bindingConfig.NamespacePrefix='NamespacePrefix';
        bindingConfig.Type__c='Type';
        bindingConfig.To__c='To';
        bindingConfig.BindingObject__c='BindingObject';
        bindingConfig.BindingObjectAlternate__c='BindingObjectAlternate';
        bindingConfig.BindingSequence__c=10.10;
        di_BindingConfigWrapper wrapper = new di_BindingConfigWrapper(bindingConfig);
        // Then
        System.assertEquals('QualifiedAPIName', wrapper.QualifiedAPIName, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.QualifiedAPIName to equal \'QualifiedAPIName\' (assertion 1)');
        System.assertEquals('DeveloperName', wrapper.DeveloperName, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.DeveloperName to equal \'DeveloperName\' (assertion 2)');
        System.assertEquals('NamespacePrefix', wrapper.NamespacePrefix, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.NamespacePrefix to equal \'NamespacePrefix\' (assertion 3)');
        System.assertEquals('Type', wrapper.Type, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.Type to equal \'Type\' (assertion 4)');
        System.assertEquals('To', wrapper.To, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.To to equal \'To\' (assertion 5)');
        System.assertEquals('BindingObject', wrapper.BindingObject, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.BindingObject to equal \'BindingObject\' (assertion 6)');
        System.assertEquals('BindingObjectAlternate', wrapper.BindingObjectAlternate, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.BindingObjectAlternate to equal \'BindingObjectAlternate\' (assertion 7)');
        System.assertEquals(10.10, wrapper.BindingSequence, 'givenBindingWrapperWithMDTThenExtractAndValidate: expected wrapper.BindingSequence to equal 10.10 (assertion 8)');
    }

    @IsTest
    static void givenBindingWrapperWithBindingNameExpectDeveloperNameEqualsBindingName(){
        // Given
        di_Binding__mdt bindingConfig = new di_Binding__mdt();
        bindingConfig.QualifiedApiName='QualifiedAPIName';
        bindingConfig.DeveloperName='DeveloperName';
        bindingConfig.BindingName__c='BindingName';
        bindingConfig.NamespacePrefix='NamespacePrefix';
        bindingConfig.Type__c='Type';
        bindingConfig.To__c='To';
        bindingConfig.BindingObject__c='BindingObject';
        bindingConfig.BindingObjectAlternate__c='BindingObjectAlternate';
        bindingConfig.BindingSequence__c=10.10;

        //when
        di_BindingConfigWrapper wrapper = new di_BindingConfigWrapper(bindingConfig);

        // Then
        System.assertEquals('QualifiedAPIName', wrapper.QualifiedAPIName, 'Expecting specific value of wrapper QualifiedAPIName');
        System.assertEquals('BindingName',  wrapper.DeveloperName, 'Expecting Developer name equals Binding Name');
        System.assertEquals('NamespacePrefix', wrapper.NamespacePrefix, 'Expecting specific value of wrapper NamespacePrefix');
        System.assertEquals('Type', wrapper.Type, 'Expecting specific value of wrapper Type');
        System.assertEquals('To', wrapper.To, 'Expecting specific value of wrapper To');
        System.assertEquals('BindingObject', wrapper.BindingObject, 'Expecting specific value of wrapper BindingObject');
        System.assertEquals('BindingObjectAlternate', wrapper.BindingObjectAlternate, 'Expecting specific value of wrapper BindingObjectAlternate');
        System.assertEquals(10.10, wrapper.BindingSequence, 'Expecting specific value of wrapper BindingSequence');
    }
}
