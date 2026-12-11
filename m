Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1859D606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 23:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D5CnxCYV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C096310E9F4;
	Fri, 11 Dec 2026 23:11:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22DFD10EA75
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 23:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797030596; x=1828566596;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=pHGSM4waITEcr0prNt7U4/7ElE4wjQwB1bP+4PgLDuI=;
 b=D5CnxCYVYP4JWfsF1s4fGB6hNvOUN4QmB+OQDxFEj4GZHEey2PFL7hUR
 iy3HUaRLfzXSmHarwn1Ns1rZKEs0ZVAfPBanYzNU3ypOKwPHuNscMlhhZ
 sAWTLriWz2iex4qblTuqLyhs8efeP7pK3rYhfCPlJ6eKxjuE6YEoewxZL
 lNeKwB/vmXz3+lwKeAr/4Ag3j3Z51YVABD29fJr3SRVR5TPpJzZYVGtmb
 g5yayqQ24zmpicW79HfQVP3THkJhf5KnbCDDo6w9zKzsx1FSf+BwaZw/i
 ji45W8u4ZLoTME+/mhyJ8y2AxQclzad5p/FxHIUWe/qH9FIAsjccKzvUA A==;
X-CSE-ConnectionGUID: USI6Q429SSWxDSGyZNTTxQ==
X-CSE-MsgGUID: YUlqM4bFRueErmhCFUfBFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6078625"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6078625"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:09:55 -0800
X-CSE-ConnectionGUID: xNDkz8A5Rq2ItPLXaTWVjg==
X-CSE-MsgGUID: OtBdY/RiRN2/zek0O9DF9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16566926"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:09:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:09:53 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 15:09:53 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.35) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:09:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fI4gienYMxCBnUdOQ2j6umCW/OEbrvMzl9eUfHQkdhoIlVlfv49WxXMnQ/STaO8GscM1Ed59dy3dXHMaqQqDdl80XzdezdaFPbm6tmDUzxsu2dHd3htI+5XLNoZnsNCOREu70gJPsZp8GDqf4B/F11mOdBCvKO9eJD8G/vBOqvXx1GN7t0zyGe4pfvGnKvehidwNarjyyllNKYzqQmaIotk/rwSwh//sFsS5LEu6pRLf0gotXbKj4hDN8mFSnCw1iTj747jK40oPhEPIbOWDcW0K/8Oq8PZW5nR0DlB4jZ8ELmKpewuXEcdPT57l02sylcOVZC6+kmIVm5BVbOeYLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pHGSM4waITEcr0prNt7U4/7ElE4wjQwB1bP+4PgLDuI=;
 b=rzHD2/GFM/nQo8/2XL6G+mlkTuxIcDeUwsQutm+K4mCGF0hm/SxGddkX6IE5CocXboJhmNr/n5WmvMipf11HEj/oeJfFQ29fm9bHxdFjszm4K4x8PEBHHOgmC9RKNNHfQRsPDSn4UU//7L7gZoJouAbFAYgivpkKOWV/ta/gmIyqHKOxBAvboPGWgLy5eyg2ST7ba5zg/4eqxNl7o472mIJsHymJfwUmw0HPmBdlZlXtTmq3Hc/PHwlfpMoyEiDXvnWyDnt4ZAlrWr6+AR8kA0ahNdCbuNbZAb/Bjnfbve/6hiR7XYNOFdC7vkPxvLIhsdgduSUuP7r/D4BXast1Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by CYXPR11MB8689.namprd11.prod.outlook.com (2603:10b6:930:d8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 23:09:49 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 23:09:49 +0000
Date: Fri, 11 Dec 2026 15:09:46 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
Message-ID: <axyCusmDZPi5/7YB@soc-5CG1426VCC.clients.intel.com>
References: <20261211224814.421381-2-umesh.nerlige.ramappa@intel.com>
 <c19be2f8-33a4-4ecf-a5d3-c51c76fa057d@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <c19be2f8-33a4-4ecf-a5d3-c51c76fa057d@intel.com>
X-ClientProxiedBy: MW4PR04CA0280.namprd04.prod.outlook.com
 (2603:10b6:303:89::15) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|CYXPR11MB8689:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c36e1f4-8267-41a5-39e1-08df57dbdae9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009221227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: J9V3T0zL9n7EwB8fGI/5j0qt+S1hG5GkYqTFLQPOppVRlB3+Vgeje0hLp/WMNjoc6/IWasarsfM/IsSW4pPYyUxlHfwVCUFjy+nPfq0xuPVmjd3xqcOkjzDnwOWrvtaS4vwA9sudHW6OKm9MjCx8wuMxU3Ej04zbOrw72im+6AxAzN0ov9oc0wsbe9c94Y+Kw/AlRGR9SvlCl4ChlCu2aIhI/rWS/0KS6UW3/RGiOevZae42ZqLwJRsaRl/WjCOnAHsByKLW+KVtM+i0iZze1WsjUKruQ4WQIe2duEKeTRfW2CRDo4oJAm0VhtJPLOr6Ul/VBpsMGblTtkVRPBxqUKbXsIKZWOsEOg9Pst6UMflai7JDf7hzY2IMMghvjgRV6EhJ4rDW1HulB/nqd/NsEHcpMPD6Q6Q9Es0oDv9lC1oZpzl2yol3wbl29cy8TLK1dq+/8bNCIxZ/jiB/6ESsVBAZZQyuXa1NWwqGcZJZZVR8MImtVDdw/iz0vm2FD5GUy2+xRrwcBQTZVzszsf056N8jGqD6Rlaikge7KNI8Fr1LqLmEts7u9SGzLMVfHXqL7+zaw0D3WV7WEj967a9CfaOnDQNahKLO7jnMdbR0BfffKSk7Yr4mWSYcodbOfJt3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009221227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVJrTUduUW96c1BsK3ZpZzdFSnNYTlE5TmIySHFXNmhia1JTYnlSVzJYeEJG?=
 =?utf-8?B?MndybXZmMUNtdERzeG51ZUVjM0Vma0VMWHJLdW5KUTQzcVZJQ25sSEZwenda?=
 =?utf-8?B?R1RpU3U1YkZKeC9VaEhWYWpLbEZxSWJXTVpHZ2Q2L0Nnc3d5Zk5xVkxoZTlN?=
 =?utf-8?B?SHVQQlFpalJyR3ZPTXZ6WFdmTzdrVUdoL2RQekJTamx6aUlaMVllTkNJUE9v?=
 =?utf-8?B?U00xOVJzVjgxSjBDbUhSMGUrUmh4dE4xbVVIWm1QbU5ydWE0bmpWbnV6QkZa?=
 =?utf-8?B?Y2NUOTcyTkYweTNKa2UzL3hWekRjUUZZWEFwci94R3FXWW9OaFpNSXZjMWdT?=
 =?utf-8?B?K3g1V25SNnVnbyt1RFdsTFpuTlpZVzJzaFZzWDNkR0s4em80Nzhpa0J5ZmJP?=
 =?utf-8?B?U2N1em5rem5EWkhhNUx1NzhBNEpOdGhqRCtyQkYwMFBIS3NqSk1rZ2dCQzVS?=
 =?utf-8?B?Q2hUSHF5Z3Ayek1COURvUzg2aFphWkl2ajRyeXZoTm5PREs2YzRYT3d2Z2Vk?=
 =?utf-8?B?Wi9HZ2RlTlR2alJRRHNlL3dzQWJUbE5jYkpvKzA4YVVBNFdvV2lPVzJoQ1Bo?=
 =?utf-8?B?T3pIbjhhaG1WRTl5WlEwM2p2NU5qS09YSEc5RFZaUmh6ZkdNTTRpaXRVYUp6?=
 =?utf-8?B?QWVDVk5yVXorcTlvV0c5ZFVUNVdYT2JPU2wwVVpNeE13ams1WXFZSExJYllF?=
 =?utf-8?B?czczWjRSWnFIVHBiaW42cG1ZRTJnNFFmN3NkS1UwQ2I4blhPRVNQMkJOYzl0?=
 =?utf-8?B?TnhhMFpxVk5JREdtTE5hYUpzalY0TEkxcnBJYmdDOXRFWE82aFVjd2xQMTcr?=
 =?utf-8?B?TjAxdGlsNDZMclVCMUE2aUlrSElBRjNYelpValVsblduU3krMFRLd3ZQTmtR?=
 =?utf-8?B?YldrR3F1OGFWVUNSY3FEZW9jK3gzMzJzeDJFT2szNXhidDJRcTZNM3pRSmRO?=
 =?utf-8?B?MXpqUE1oMVFzamY5L0VXeFJZL2ZBV3RLdVJWejJlVHNONG1Yd2FGVjg5SmQv?=
 =?utf-8?B?KzNnVExpU0hCejNES2R4cGJ2bXg2Ylh5WEpxVDkvRTVmY2tqU3IvTzZsRGps?=
 =?utf-8?B?SXBJUE9mRHNVVnJqQlNvVEJPcFhGUVVDZ0syLzZuOTZ4QXE4bnkvT0EvT2dw?=
 =?utf-8?B?dWc4MFJjSnFhdlNYNngwZDZaVyswbDNHaEtaa0ppQ01HSFpHQWxoTWpxM25r?=
 =?utf-8?B?ZjRIWHd5UGN0OVlnZnVOM1BISVlPV3ZTU1MvZXg4N0lZY1l4cEl0R1NDbEpk?=
 =?utf-8?B?YlMwNDQzaThZeVNFWlZIUkp6Qng4NjErd0ZYd1pWRkFyNzhwTG9KVzB4MVhp?=
 =?utf-8?B?cnAyV0RCcDFQb0ZDdmRNQ2poN1NrQjNIWGZudGtaS2dmRUtTVWZudmsxTU9M?=
 =?utf-8?B?L2t2YTBURklLTzVybFF4MjlkS1RFM3hKeEJ5NTd0VEJTanlNRGtEeU5YbjNh?=
 =?utf-8?B?ZzZPNDVTOVRXeEYrR0YrWEdkK1dybDd5TklWQW1HNEt6SERhR1R6Z2M2aXNj?=
 =?utf-8?B?TzA3ajJMZmhqc1krUDF3emFQZEwyaVFSMHBBK2ZTN0ZhYm84ODVocE1HbGZr?=
 =?utf-8?B?QnNMT0FkL2d5RC93a2s2Q3RLS2NvRWJxU2ZlK3paeHdnYlVBMGpmb2c4SkVT?=
 =?utf-8?B?dnVCKytXcnNINFBHa0R1MGI2MWtyR0RycndqVzBOd243K2tWSFpvc2tJSmhW?=
 =?utf-8?B?Qi9RdmMyUDJVTlU2QVQ0aEpiZDVBdnNBQWNncVdmVzJCdlVlRnV0Sm9Dc3RL?=
 =?utf-8?B?bHpRTlE4ODBGNERaNWJrc0w4MHdYbVZBcHFTMCtDazR1WXBjdU9VdGpaaXFG?=
 =?utf-8?B?Yy9mQUpVakx3Z0hpbG9qVkRGSzBpZVlCcW9RVERUVGdscGxEdmI5cDAxTUFk?=
 =?utf-8?B?UW5NQVJXM1hRWVRYNDY1aWhQT25BRWpRM3lqa0dXbCtRa1dtL0hpWXIzQk5p?=
 =?utf-8?B?Sm1zcllJRUFtYVJ0dWQzWC96NUlHRjA5UkhSbTdNQzhmL3NHb0JwOWxFS1VI?=
 =?utf-8?B?N2lEdU1vaGhmWDN5SDNudXprY1l5YXJycFl2ei8vK1pJd0FEMUd2SjR1aktG?=
 =?utf-8?B?enFmYmc1MHF1MlJrS25EdFNPZkl6aU5QRENTNjl1QTN4cGg4M3Vwbnl1RExZ?=
 =?utf-8?B?L1VtRTZYTHFEREZ2OTl6WFpsdUo1cDNiTWZFSkpNZmtuMVYrT0c4ZG1CazlS?=
 =?utf-8?B?bTdqYW56SDNUdVdtN0Faa29OR3dHSjZRMU1TMVMxdjkvYVROczl2VWNxbHkv?=
 =?utf-8?B?L2VvZVlERWNhQWJRNi9Gam5pekVmOHNxd3V2c21QdFZPc2RqWW1JY3RRUkxI?=
 =?utf-8?B?bU5lOEtyR1ViWWtNQzRiWGlHNSs5QkVLeDg4WlZEWTlBYzVsNmR4em96SWtJ?=
 =?utf-8?Q?l+bNtNp9p7+ibJyhQdxkAZPkoK6zoElg0s41U?=
X-Exchange-RoutingPolicyChecked: eqFsfvX8tP9Y+oKnOWjVuRrx/y56HZb1EIkdjIfoSvjHNn8mo0Ee4t8CC/UkvkaAzu9apnsgODSMFT8UWUEpNuHmORwg36quvSV/BHgR9mpRaOVrGjPc4IJFUX+jtjegUGQOZ2+dmLM9MlPQ+OnSnKoy25iDhrwqIlrsvL+6nsKR4YKhzxWf5cG8/gDkO0bhB0InTql9S3Q7AlkI7zi/1lCCKplbnhJpphd6gnaxOQj7I4sA0vBFRaU2Zz7t6NYtVaD7BQQLdJuDP7VRDiX34ECe3mlePg4etz69uDtmLDxHOvFeIrpOcTt7XzQw0xt3wrNwqp+fHU1cXvMiRf8SaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c36e1f4-8267-41a5-39e1-08df57dbdae9
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 23:09:49.4962 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lzD5QCL+swHZ6DqmW9meQH4IRQoddtGwwWDfna2SlH9k7hSfQTwyzAGbBQkkrhFzWuCg9N03YTNyfHugBUxfl7FsLKT7qAuHOSxY4zjzg1s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR11MB8689
X-OriginatorOrg: intel.com
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:57:15PM -0800, Ceraolo Spurio, Daniele wrote:
>
>
>On 12/11/2026 2:48 PM, Umesh Nerlige Ramappa wrote:
>>On GuC-based platforms, backend could switch work at a very fast rate
>>determined by "timeslice_duration_ms". For a default value of 1 ms, the
>>switching latencies could add up really quickly over the test duration.
>>
>>While this works fine, workaround and other factors that may kick in for
>>some platforms at context switches add to the context switch latencies.
>>
>>Choose a reasonable timeslice for this test so that expected and actual
>>busyness is within acceptable threshold. A 10ms timeslice works well for
>>this specific use case.
>>
>>Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/4349
>>Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
>>---
>>v2: Use gem_engine_property_scanf/printf instead of opening the engine
>>     sysfs directory directly (Daniele)
>>---
>>  tests/intel/perf_pmu.c | 30 ++++++++++++++++++++++++++++++
>>  1 file changed, 30 insertions(+)
>>
>>diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
>>index 3a7f3410961f..070585f26720 100644
>>--- a/tests/intel/perf_pmu.c
>>+++ b/tests/intel/perf_pmu.c
>>@@ -405,6 +405,20 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
>>  	gem_quiescent_gpu(gem_fd);
>>  }
>>+static void set_timeslice(int fd, const char *engine, unsigned int value)
>>+{
>>+	unsigned int delay;
>>+
>>+	igt_debug("setting timeslice to %u ms\n", value);
>>+	igt_assert_lt(0, gem_engine_property_printf(fd, engine,
>>+						    "timeslice_duration_ms",
>>+						    "%u", value));
>>+	igt_assert_eq(gem_engine_property_scanf(fd, engine,
>>+						"timeslice_duration_ms",
>>+						"%u", &delay), 1);
>>+	igt_assert_eq(delay, value);
>>+}
>>+
>>  /*
>>   * This test has a potentially low rate of catching the issue it is trying to
>>   * catch. Or in other words, quite high rate of false negative successes. We
>>@@ -420,6 +434,19 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
>>  	const intel_ctx_t *tmp_ctx;
>>  	int fd;
>>  	uint64_t ahnd = get_reloc_ahnd(gem_fd, ctx->id), ahndN;
>>+	unsigned int saved;
>>+
>>+	/*
>>+	 * Set a larger timeslice to minimize the engine busyness differences
>>+	 * due to context switch times
>>+	 */
>>+	if (gem_using_guc_submission(gem_fd)) {
>>+		igt_require(gem_engine_property_scanf(gem_fd, e->name,
>>+						      "timeslice_duration_ms",
>>+						      "%u", &saved) == 1);
>>+		igt_debug("initial timeslice %u ms\n", saved);
>>+		set_timeslice(gem_fd, e->name, 10);
>>+	}
>>  	tmp_ctx = intel_ctx_create(gem_fd, &ctx->cfg);
>>  	ahndN = get_reloc_ahnd(gem_fd, tmp_ctx->id);
>>@@ -474,6 +501,9 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
>>  	put_ahnd(ahnd);
>>  	put_ahnd(ahndN);
>>+	if (gem_using_guc_submission(gem_fd))
>>+		set_timeslice(gem_fd, e->name, saved);
>
>I didn't consider it when reviewing v1, but it might be better to move 
>this to an exit handler so it always executes even if we assert out. 
>However, AFAICS we don't have any asserts between the save and this 
>restore, so not a blocking issue.

Hmm, but other calls may have asserts inside them. Let me handle that as 
well then.

Thanks,
Umesh
>
>Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
>Daniele
>
>>+
>>  	assert_within_epsilon(val, ts[1] - ts[0], tolerance);
>>  	igt_assert_eq(val2, 0);
>
