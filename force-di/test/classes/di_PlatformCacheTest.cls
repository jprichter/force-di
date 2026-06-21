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
@IsTest
@SuppressWarnings('PMD.ApexDoc, PMD.ApexUnitTestClassShouldHaveRunAs, PMD.ClassNamingConventions, PMD.ExcessiveParameterList')
private with sharing class di_PlatformCacheTest {

    static final String EXPECTED_PARTITION_NAME = 'diPartition';

    @IsTest
    private static void givenNoPlatformCacheInstanceThenCreate(){
        // Given/ When
        di_PlatformCache cache = di_PlatformCache.getInstance();

        //Then
        System.assertEquals(true, cache == di_PlatformCache.instance, 'givenNoPlatformCacheInstanceThenCreate: expected cache == di_PlatformCache.instance to equal true (assertion 1)');

    }

    @IsTest
    private static void givenPlatformCacheConfigThenCreate(){
        // Given/ When
        di_Configurations__c config = di_PlatformCache.getConfig();
        //Then
        System.assertEquals(true, config!=null, 'givenPlatformCacheConfigThenCreate: expected config!=null to equal true (assertion 1)');

    }

    @IsTest
    private static void givenStoringBindingIsTrueThenGet(){
        // Given/ When configuration is true
        makeData();
        //Then
        //  depending on the org, the cache partition may not be present.
        //  If that is the case, then the isStoringBindingInPlatformCache() method
        //  will return false regardless what we setup in the makeData() method here
        //  in the test class
        if ( di_PlatformCache.getPartition() == null )
        {
            System.assertEquals(false, di_PlatformCache.isStoringBindingInPlatformCache(), 'givenStoringBindingIsTrueThenGet: expected di_PlatformCache.isStoringBindingInPlatformCache() to equal false (assertion 1)');
        }
        else
        {
            System.assertEquals(true, di_PlatformCache.isStoringBindingInPlatformCache(), 'givenStoringBindingIsTrueThenGet: expected di_PlatformCache.isStoringBindingInPlatformCache() to equal true (assertion 2)');
        }
    }

    @IsTest
    private static void givenPartitionNameSetThenGetNonNull(){
        // Given/ When partition name is set
        makeData();
        //Then
        System.assertEquals(EXPECTED_PARTITION_NAME, di_PlatformCache.getPartitionName(), 'givenPartitionNameSetThenGetNonNull: expected di_PlatformCache.getPartitionName() to equal EXPECTED_PARTITION_NAME (assertion 1)');

    }

    @IsTest
    private static void givenPartitionTTLSetThenGetSeconds(){
        // Given/ When partition name is set
        di_PlatformCache cache = di_PlatformCache.getInstance();
        //Then
        System.assertEquals(di_PlatformCache.NUM_OF_SECS_IN24HR, cache.getPartitionTTL(), 'givenPartitionTTLSetThenGetSeconds: expected cache.getPartitionTTL() to equal di_PlatformCache.NUM_OF_SECS_IN24HR (assertion 1)');

    }

    @IsTest
    private static void givenNoDataInCachePartitionThenGetEmptyKeys(){
        // Given/ When partition name is set
        makeData();
        di_PlatformCache cache = di_PlatformCache.getInstance();
        //Then
        System.assertEquals(0, cache.getCacheKeyIndexMap().size(), 'givenNoDataInCachePartitionThenGetEmptyKeys: expected cache.getCacheKeyIndexMap().size() to equal 0 (assertion 1)');

    }
    @IsTest
    private static void givenDataInCachePartitionIsNotEnabledThenGetEmptyKeys(){
        // Given when not storing ( )
        makeData(false);
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // create binding
        di_Binding binding = di_Binding.newInstance(
            di_Binding.BindingType.Apex,
            di_BindingTest.Bob.class.getName(), null, null, di_BindingTest.Bob.class.getName(), null);
        // When
        cache.addBindingToPlatformCache(binding);
        //Then
        System.assertEquals(0, cache.getCacheKeyIndexMap().size(), 'givenDataInCachePartitionIsNotEnabledThenGetEmptyKeys: expected cache.getCacheKeyIndexMap().size() to equal 0 (assertion 1)');

    }

    @IsTest
    private static void givenDataInCachePartitionIsEnabledThenGetEmptyKeys(){
        // Given when  storing ( )
        Integer expected=0;
        makeData(true);
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // if there IS NO Partition created; let's not FAIL
        Cache.OrgPartition orgPartition = di_PlatformCache.getPartition();
        // if we have cache informaiton, then we expect 1
        if ( orgPartition != null ) {
            expected=1;
        }
        // create binding
        di_Binding binding = di_Binding.newInstance(
            di_Binding.BindingType.Apex,
            di_BindingTest.Bob.class.getName(), null, null, di_BindingTest.Bob.class.getName(), null);
        // When
        cache.addBindingToPlatformCache(binding);
        //Then
        System.assertEquals(expected, cache.getCacheKeyIndexMap().size(), 'givenDataInCachePartitionIsEnabledThenGetEmptyKeys: expected cache.getCacheKeyIndexMap().size() to equal expected (assertion 1)');

    }

    @IsTest
    private static void  givenCachedBindingsClearThenGetEmpty(){
        // Given
        makeData(true);

        // When
        di_PlatformCache.clearCachedBindings();
        Set<String> keys = di_PlatformCache.getPartitionKeys();
        //Then
        System.assertEquals(true, keys == null || keys.size()==0, 'givenCachedBindingsClearThenGetEmpty: expected keys == null || keys.size()==0 to equal true (assertion 1)');

    }

    @IsTest
    private static void givenInvalidDeveloperNameThenGetEmptyKeys(){
        // Given
        makeData(true);
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // when
        list<di_Binding>  binding = cache.retrieveBindings(null,Account.sObjectType);
        //Then
        System.assertEquals(0, binding.size(), 'givenInvalidDeveloperNameThenGetEmptyKeys: expected binding.size() to equal 0 (assertion 1)');
    }
    @IsTest
    private static void givenInvalidSObjectTypeThenGetEmptyKeys(){
        // Given
        makeData(true);
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // when
        list<di_Binding>  binding = cache.retrieveBindings('value',null);
        //Then
        System.assertEquals(0, binding.size(), 'givenInvalidSObjectTypeThenGetEmptyKeys: expected binding.size() to equal 0 (assertion 1)');
    }
    //
    @IsTest
    private static void givenCacheMapAddedThenGetKeys(){
        // Given
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // When
        Cache.OrgPartition orgPartition = di_PlatformCache.getPartition();
        //Then
        System.assertEquals(orgPartition != null, cache.pushCacheKeyIndexMapToCache(), 'givenCacheMapAddedThenGetKeys: expected cache.pushCacheKeyIndexMapToCache() to equal orgPartition != null (assertion 1)');
    }
    @IsTest
    private static void givenLogMethodThenGetKeys(){
        // Given
        di_PlatformCache.DEBUGGING = true;
        // When
        //Then
        System.assertEquals(true, di_PlatformCache.log('test'), 'givenLogMethodThenGetKeys: expected di_PlatformCache.log(\'test\') to equal true (assertion 1)');
        System.assertEquals(true, di_PlatformCache.log(new NullPointerException()), 'givenLogMethodThenGetKeys: expected di_PlatformCache.log(new NullPointerException()) to equal true (assertion 2)');
    }

    @IsTest
    private static void givenValidBindingThenAddBinding(){
        // Given
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // create binding
        di_Binding binding = di_Binding.newInstance(
            di_Binding.BindingType.Apex,
            di_BindingTest.Bob.class.getName(), null, null, di_BindingTest.Bob.class.getName(), null);
        String workingDeveloperName = binding.developerName.toLowerCase().trim();

        // When
        cache.addBindingToKeyIndex(binding);
        // Then
        System.assertEquals(1, cache.getCacheKeyIndexMap().size(), 'givenValidBindingThenAddBinding: expected cache.getCacheKeyIndexMap().size() to equal 1 (assertion 1)');
        System.assertNotEquals(null, cache.getCacheKeyIndexMap().get(workingDeveloperName), 'givenValidBindingThenAddBinding: expected cache.getCacheKeyIndexMap().get(workingDeveloperName) to differ from null (assertion 2)');
    }

    //
    @IsTest
    private static void givenValidTSTypeAndNameThenHash(){
        //
        // Given
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // When
        String hash= cache.constructKeyName(Account.sObjectType,'test');
        // Then
        System.assertEquals(true, hash != null, 'givenValidTSTypeAndNameThenHash: expected hash != null to equal true (assertion 1)');

    }
    //
    @IsTest
    private static void givenKeyIndexNameThenGetKey(){
        //
        // Given
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // When
        // Then
        System.assertEquals(di_PlatformCache.BINDING_KEY, cache.getKeyIndexName(), 'givenKeyIndexNameThenGetKey: expected cache.getKeyIndexName() to equal di_PlatformCache.BINDING_KEY (assertion 1)');

    }
    //
    @IsTest
    private static void givenValidSTypeAndNameThenHash(){
        //
        // Given
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // When
        String hash= cache.constructKeyName(Account.sObjectType,'test');
        // Then
        System.assertEquals(true, hash != null, 'givenValidSTypeAndNameThenHash: expected hash != null to equal true (assertion 1)');

    }

    //
    @IsTest
    private static void givenDevNameAndSTypeThenGetHashAndKey(){
        //
        // Given
        di_PlatformCache cache = di_PlatformCache.getInstance();
        // When
        String key= cache.getKeyName('test',Account.sObjectType),
               hash= cache.constructKeyName(Account.sObjectType,'test');
        // Then
        System.assertEquals(hash, key, 'givenDevNameAndSTypeThenGetHashAndKey: expected key to equal hash (assertion 1)');

    }

    @IsTest
    private static void givenReadOnlyAccessThenGetInstance(){
        // Given
        User ruser = di_PlatformCacheTest.setROTestUser(false,false,false,false);
        System.runAs(ruser) {
            // Then
            di_Configurations__c config = di_PlatformCache.getConfig();
            System.assertEquals(true, config!=null, 'givenReadOnlyAccessThenGetInstance: expected config!=null to equal true (assertion 1)');
            System.assertEquals(false, config.UsePlatformCacheToStoreBindings__c, 'givenReadOnlyAccessThenGetInstance: expected config.UsePlatformCacheToStoreBindings__c to equal false (assertion 2)');
            System.assertEquals(null, config.OrgCachePartitionName__c, 'givenReadOnlyAccessThenGetInstance: expected config.OrgCachePartitionName__c to equal null (assertion 3)');
        }
    }

    @IsTest
    private static void givenANewConfigSettingThenGetThatInstance(){
        // Given
        User ruser = di_PlatformCacheTest.setROTestUser(false,false,false,false);
        final String partition = 'test';
        di_Configurations__c usrConfig = new di_Configurations__c();
        usrConfig.SetupOwnerId = ruser.Id;
        usrConfig.UsePlatformCacheToStoreBindings__c = true;
        usrConfig.OrgCachePartitionName__c = partition;
        insert usrConfig;

        System.runAs(ruser) {
            // Then
            di_Configurations__c config = di_PlatformCache.getConfig();
            System.assertEquals(true, config!=null, 'givenANewConfigSettingThenGetThatInstance: expected config!=null to equal true (assertion 1)');
            System.assertEquals(true, config.UsePlatformCacheToStoreBindings__c, 'givenANewConfigSettingThenGetThatInstance: expected config.UsePlatformCacheToStoreBindings__c to equal true (assertion 2)');
            System.assertEquals(PARTITION, config.OrgCachePartitionName__c, 'givenANewConfigSettingThenGetThatInstance: expected config.OrgCachePartitionName__c to equal PARTITION (assertion 3)');
        }
    }
    //
    ///////////////////////////////////////////////////////////////////////////////
    // Private Helper
    ///////////////////////////////////////////////////////////////////////////////

    private static void makeData(){
        makeData(true);
    }

    private static void makeData(Boolean isStoring){
        di_Configurations__c setting = new di_Configurations__c(SetupOwnerId=Userinfo.getUserId());

        setting.OrgCachePartitionName__c = EXPECTED_PARTITION_NAME;
        setting.UsePlatformCacheToStoreBindings__c = isStoring;
        insert setting;
    }

    /**
     * readonly user
     */
    private static User setROTestUser(Boolean read, Boolean create, Boolean edit, Boolean remove){
        Profile prof;
        try {
            prof = [SELECT Id FROM Profile WHERE Name = 'Read Only'];
        } catch (QueryException ex) {
            if (ex.getMessage().contains('List has no rows for assignment to SObject')) {
                // #315 If the "Read Only" Profile is absent, then assume it's a Spring '21 org and see if there's a
                // "Minimum Access - Salesforce" Profile we can use instead.
                prof = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
            }
        }

        User newUser = new User(Alias = 'readonly',
                                Email='standarduser@mytest.com',
                                EmailEncodingKey='UTF-8',
                                LastName='TestingReadOnly',
                                LanguageLocaleKey='en_US',
                                LocaleSidKey='en_US',
                                ProfileId = prof.Id,
                                TimeZoneSidKey='America/Los_Angeles',
                                UserName='readonly@mytest.com');

        insert newUser;

        return newUser;
    }// end of setTestUser
}
