Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8AD606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D+jBGLnJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2C2F10E685;
	Mon, 30 Nov 2026 09:27:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FC1A10EDEC
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 09:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030710; x=1827566710;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=c29nEPAjM0KI4AqkQxRrMP6sIcHyHMthet36GZv3VLg=;
 b=D+jBGLnJzJmbg+xjt30E2eTl4GOvdFgyoyZ/nCGz8LVvYU6weugsTUSy
 OMerwH/pkhT2/tNvxo+CTIIvslgTA648ABnI5f0Knchw0tCOKFfBvIJY9
 aHGPrvTsQM3Kqjn8Bfez5LAbRRsAwcL6526R0o/cn7x2wPxFYWAt+2Ep7
 NRy5v/XeTrmXNGujdmt7821HRpTa06xC57u1e/VvD1X9OUUaZt2WYJZFD
 TGnZwZcny9cHgjtgLMIn1NnCZGzyEL3zc66i/sfyuvBo90Z1aSfeO1XZx
 2LUxH7cljPX2BIzoRxeraNyTVT++XHfaBTe3DHfSSpvbHAUUAzf1r6kfm g==;
X-CSE-ConnectionGUID: s+1SOwuORGGptZ24bLk81w==
X-CSE-MsgGUID: FOYnDC2vRhi5YyefUuaziQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4767984"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4767984"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:25:08 -0800
X-CSE-ConnectionGUID: 8ZuaF8XcRtKl5gBC/CTYGQ==
X-CSE-MsgGUID: l5q8hoMoSquJf7yEoYlnBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13211398"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:25:07 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:25:07 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:25:07 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.31) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:25:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fRel7G3VaGMvSUuvIOY1XBOihOy5j6fIN6d1uHyo/UOwjNYa8If9Rm5rueT4a0dNVXSqy7qT4FF7FFcy1eQvBankoa8v/v0vqX9SMRx470zI7m71TxiPj3UtJBoZckA5JAOy2lNzkEh41XYfLRz5lwarOpFlnr1aVCIsUgxOSwFS2UVQwXFuISpGGfmIB9vatlzYimpHCrdcXi+uggA3FSUB10JZ8l3z3W7wNrs3DdOQ1vBzqtW45hoTSVT4Xctn8hET9snMws4E/Pgye8uJ2xJ6xKOZsy2A3lUgwuYPaqy6dOwdUj5kcEx2v/5I8AtehfnvvnPPJKB9wqdaRFiSww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c29nEPAjM0KI4AqkQxRrMP6sIcHyHMthet36GZv3VLg=;
 b=sIsuDrVfC6oPC6DEGiyv3EN6lCtgB9Z8ACLQkDnXy/6594IjKfCf5fZCGiq3X3gOOhDm0m5iYVrbd+4/n+zpwScRaz8uL1XgyWqREcsGes8ImcpVg2uaWfgIQJxHftywDdF9V5vMSHIDCUSuoK4V1MUgqvc1yeY5XglXq0lJYKVMge/vSvXSVZtCg/AXpgn1WmYwN61hF/pWta8rfWqC4A62oeUqMUcJ6Dj/TYxwmoGxISKewANFE9+i4QWVtUT4p4/OaT04vKLUT5LLmN2m+dHpGNS7L632QJD/MUrOqcXm0O5jRy0lPabpTP7aGDYkxn3y8xwH6rVDI6E1dPCEiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6407.namprd11.prod.outlook.com (2603:10b6:8:b4::11) by
 CY8PR11MB7315.namprd11.prod.outlook.com (2603:10b6:930:9e::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Mon, 30 Nov 2026 09:25:02 +0000
Received: from DM4PR11MB6407.namprd11.prod.outlook.com
 ([fe80::26bd:1704:645f:7fd4]) by DM4PR11MB6407.namprd11.prod.outlook.com
 ([fe80::26bd:1704:645f:7fd4%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:25:02 +0000
Message-ID: <929aa2f9-5515-41e4-9dca-f5c6723c91b6@intel.com>
Date: Mon, 30 Nov 2026 14:54:56 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 2/2] tests/intel/xe_survivability: Avoid leaking
 configfs device groups
To: Soham Purkait <soham.purkait@intel.com>, <igt-dev@lists.freedesktop.org>, 
 <riana.tauro@intel.com>, <badal.nilawar@intel.com>,
 <kamil.konieczny@intel.com>
CC: <anshuman.gupta@intel.com>
References: <20261127102438.2249575-4-soham.purkait@intel.com>
 <20261127102438.2249575-6-soham.purkait@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261127102438.2249575-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0176.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::17) To DM4PR11MB6407.namprd11.prod.outlook.com
 (2603:10b6:8:b4::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB6407:EE_|CY8PR11MB7315:EE_
X-MS-Office365-Filtering-Correlation-Id: 0644246e-9142-442e-d3af-08df4ec3d001
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 7MGpRJ3KOMP0aVRI9cguTJdzXSoECD5edWJQWwPc/2KN5DhPv9Rh9ZK791IcRVZ+xNL8T6MS73vZK/m1zYIv3JXdog6zAQ5HPN+kwzp5lx+xAhUpOeGe9FBKM3UTuA6zozNBmRz31mFaCCyeLAtcL7nLBLa6n4+FSr9Yo3Wz1ihlMSrr43xbwSTez977kpZO9L2/ilN9TxNg6KkIKxLVYu1S96oeKjZ7qvCXpKPI1cdReWamfRP64eQ1M5vnux0PreX9SYASKfKlbGWmXojWZwDvW9ZJM3dtZLN2GviXZIykZX0V41pezvCuyFcEMoO7d8XQmzUkut0StIjllp5E3JSq6kSHVoCiLNFXDc4wcbJwzh49e2vUcWiSF5k4qNZm1WnWpyTs/rXOyMtPzTg/WQa2N7TPfz+TAm8jemQcLs/lydt7JXN3as/zKeonhGUIDReO2sSQL5MsqZOVoHYyknBMpNC5fE0KWl2f15IHtb++Wpce2NZgocZynoF4pxqbUSQD7sRWdFzE9DMaZzSpiEkyfX+U3dnuwHpvweLdnutKPW0zc4ws1P6RPDDdFuAfBRPOQiM8CJULz2BV/E9NYU/paXsN8KR5DlVVXAyw4KmeaLl/cd+EVYF+/5qQyGS0KCqHIQNj7rDdCn5GSN6o7pDBzJoQZiN1swxUGDq4GpM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6407.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czRGc3dpWFBDS0J5N0VhK2dyWTFMVDlXRjdaenJNM1QyNEpmOHJWSXl2NVJF?=
 =?utf-8?B?aGJFV01IS3h5WG5qTFlWNjJ0b3N5MzM4ODJ0R2RnSk5VbDB2M3dhS2t1aDc4?=
 =?utf-8?B?NE04VzAwOUpLNVlsbFNnTENjcDZOaUh3QzVqWUN4bWszLzVDT051a2hUYXVI?=
 =?utf-8?B?VGczb2toenlsdVVVVXFLR0RRU1dmS3piK1FuRk41ZVNrNU9xYVpWMm1nU0dD?=
 =?utf-8?B?MDZFZFZiVE44OUJaL0FXUnlDa1hreEZUd0E0RlA5NUpwTnRGM3dBSlhNeHJs?=
 =?utf-8?B?bjRYMlZWNXFTbFJjbmtkY3NqQWc4TlN3aWFTWmt5NDc0ZTlRNnpURXY4a2NN?=
 =?utf-8?B?UkF5OHlUbC9vamVpbFFzV3hYaVJpY1JvNlduK3dQTC93OTJ3TzV4blM5QnZC?=
 =?utf-8?B?QzVyTEFNcjluYWlqTUpwZXE4MjhIZytuWkV2blRlSXhHeUFXamZTUFVlM3Ja?=
 =?utf-8?B?cUpqM1BtK21MTm05MWs5WkZFS2dvc3NPNGhpd3FzbnU5YVF3UTdqSGhLTHNt?=
 =?utf-8?B?R3NHbURSN29XWW0xWjJzS0V2U25EWWZiNmlHMkFyeDlNR2NwU3ZZeldKYy9a?=
 =?utf-8?B?U3Z6NmVTalNBNTYyWVN0d01QNGp3MEhkUzlBSjdJTnpRL3dNRjVKQ0ZqUXVC?=
 =?utf-8?B?K0x4dTcxdDR4VWFvZkdTbENaS242clllaWFVazV4SGtWSldGYkJ2ZUJtMXNY?=
 =?utf-8?B?c1ZDMGRsaW9VM1FkbFp6WjAvaGNzK0FiQ2FBQXdYcTZDZU94ejZXU3BlSjRn?=
 =?utf-8?B?TjRUSitBbTl1ZC9Jd3VYcHcxT0NXMU5PYzFkemRNS0pvN2twOUF0VWhkOE5t?=
 =?utf-8?B?UzZxaDVOV2swMXg3UUMxeWVjL3lMaWRIdDBCVXptZWVPcGJXRnAzcXVYMDBk?=
 =?utf-8?B?RzNYdjhWcDAxd051Mm1VTzNFQXpEblBIRm5yYTVBTjRrdk9jU1RUQUd1UHdh?=
 =?utf-8?B?N2VQV0tJUW1hbEVUME5TRXFIc0VKZDVwYkVtcE9LbUNWblphRkJLRTJMVUhJ?=
 =?utf-8?B?Zmtzbm5XM1pPcEpiZVhjQlJkRkdCc1IvMzZ2bG45eWxYSFFVY0NSaGhGTWxW?=
 =?utf-8?B?b0paZWNBaytJdmgwakw0Z0wrWTNzVEpoVWQ1L0J0YkhmQUVwNXh2NTFWRkpG?=
 =?utf-8?B?dG5lWW9KK2pVZnV1KzJrZW1HYjl0bjFuZWRXU0RwQzNDRzJuNFJFNVZsdk9P?=
 =?utf-8?B?UHFycG5TdWJPZFRCN2R5S3cwaWoxSUhSSDlZb3o1UEFMdmcxU2V0S2QreVp5?=
 =?utf-8?B?dk16UkJTWG1kaUNPaDY5bVRwZTVJZllMN1g0NEowT29XUzVqNE1Lc0p1RklR?=
 =?utf-8?B?MmgzZ20rcUpNWWkwWUpLOWluczRQRE1FMWg5cVQwQnJZbm5oWkhGNUYxS1Vw?=
 =?utf-8?B?YVBpbkRRQkhZK0EyRU1QSWFEWVNwZ1dIVXQrK2pEYXFOVks5UkZuSlJ1YW9K?=
 =?utf-8?B?RnJOTldPQ25BejJQL1l3RjVHN3JiUVo1TGd6N1ZYTXJzTkVyY3k4aGZXVGFp?=
 =?utf-8?B?ZklFcHdnUkhLdXVlWWxxWU5UNTVkVEM4ekVUS1ZacEI5WjlVcnVld2dPN3dC?=
 =?utf-8?B?aFFjd1BoYVB3V0lxcmdxcE1rZy94ZnFwSGZXM1NuWnZaTXJVb3dOVk5oQVc1?=
 =?utf-8?B?RWQ1M01TakJjeGpYNm1JdUVVS2Nrdmo4Z3ZwbGVCckR3dXU0b0k4NEp0ZFp5?=
 =?utf-8?B?QW85dlRjaTVyTDVNNTE2bGI1Y2Qxdk1qU2hROU44cXhud3VpM1RzSkpqcDh5?=
 =?utf-8?B?YlZHZVpTSVJIU3MyZmgzOG10TjRTWFRwN0dsUkhHbzBFZlhmWVpoSjFETlNx?=
 =?utf-8?B?VkxxSnFHenhrNUprZlZBWXgwR3hHVXlLb0JINnM5TWJLUVZxdjI3M3U0eXpH?=
 =?utf-8?B?ZXY0Wjlpd25zM1I3ektQRThYbjdQVnBYdmgxWUlDUFRkMnJMMjBWNUU5ZlR3?=
 =?utf-8?B?d2U2NTFDRTNTNkNUUFJnUHYzRUtNZlRoQVM1Q28wcjBqOUJJbUZuaUV1OFlj?=
 =?utf-8?B?RTExaU9HZzAra0xRZEJoWGlEU2M0MWxDa0xwamRvM0NKWFBEbmpQMFl6UTdJ?=
 =?utf-8?B?Qm5tTE9adXlVM1FKckgzMFdiZGhDTFhJdldEMW9GTkp4WEpJZ0dxT3VNd2tV?=
 =?utf-8?B?blQ3L0dsV2dIa2tpUWxKZm4xVS9tbG9JWWN6dllwcmdFOTRJM3hzb1pXcjhM?=
 =?utf-8?B?UTEwMGozN0Y5YzFnQUNvN2VyZWYvMGl4cENwbmVnZDdGMkx6UGpKWlNVWkVE?=
 =?utf-8?B?bDZaVUtZK0NBT2FqakdlMm9qQ3FmOGFIYk9ZT3VjU3Y0V0tzUEZJTmNVMTNN?=
 =?utf-8?B?QkwyQitBbnZ3bmdDc3B3Q1pFS3ZveHhtQjJndWhjbHk4SkVQUnJkQT09?=
X-Exchange-RoutingPolicyChecked: l0pjLYWeIBEHqdUHHoqt2SiejjZInY+VRlP9pkR+CKyoDV6zulyxnceP6mzq4mAT3RdRdifygMZBbaV86Ktsg3YaY8iypfVrBWwEQktLLEy864SE1AdSXEpvF7bhdiAJd/MnlfjKeD3OH34wdLICev8rYd0K8WCG39BjzZJHrzCGD5NZ6UBxLX1P3+BEG3BqIxV8sIk3RaTnYafW2Xp75qJBZeb8OIimD06u8WHRGbuautHIFV8xuXIfwH3OMwLkV12mFeQQa/EJgp5It255GyTEEPAHczcIN1H1fe3DfKp0hZFFhehWT/lw/kECrJQOVIwC/aPX6axz6jSiTOaoxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0644246e-9142-442e-d3af-08df4ec3d001
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6407.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:25:02.7157 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VLlQxSlUl28jVH/oZcHg8o3eTg6sOpkBjjo+ZfPGxqOuOMdPAayyT6v4BXc0K43ihxGKx/mrTQK6tPaLS2aYMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7315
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 27-11-2026 15:54, Soham Purkait wrote:
> Reuse pre-existing groups without removing them, and clean up
> test-created groups and fds in the survivability tests.
>
> v1:
>   - Split the patch. (Anirban)
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
>   tests/intel/xe_survivability.c | 37 +++++++++++++++++++++++-----------
>   1 file changed, 25 insertions(+), 12 deletions(-)
>
> diff --git a/tests/intel/xe_survivability.c b/tests/intel/xe_survivability.c
> index 6d5423be7..476802851 100644
> --- a/tests/intel/xe_survivability.c
> +++ b/tests/intel/xe_survivability.c
> @@ -40,7 +40,8 @@
>   
>   static char bus_addr[NAME_MAX];
>   static char *snd_driver;
> -
> +static int configfs_fd = -1;
> +static int active_configfs_device_fd = -1;
>   static bool configfs_group_preexisting;
>   
>   static void ignore_wedged_in_dmesg(void)
> @@ -157,17 +158,28 @@ static int find_i2c_adapter(struct pci_device *pci_xe)
>   	return i2c_adapter;
>   }
>   
> +static void close_configfs_group(void)
> +{
> +	if (active_configfs_device_fd < 0)
> +		return;
> +
> +	igt_configfs_close_device_group(configfs_fd, bus_addr, active_configfs_device_fd,
> +					configfs_group_preexisting);
> +	active_configfs_device_fd = -1;
> +	configfs_group_preexisting = false;
> +}
> +
>   static void restore(int sig)
>   {
> -	int configfs_fd;
>   
>   	igt_audio_driver_unload(&snd_driver);
>   	igt_kmod_unbind("xe", bus_addr);
>   
> -	configfs_fd = igt_configfs_open("xe");
> -	if (configfs_fd >= 0 && !configfs_group_preexisting)
> -		igt_fs_remove_dir(configfs_fd, bus_addr);
> -	close(configfs_fd);
> +	close_configfs_group();
> +	if (configfs_fd >= 0) {
> +		close(configfs_fd);
> +		configfs_fd = -1;
> +	}
>   
>   	igt_kmod_bind("xe", bus_addr);
>   
> @@ -215,7 +227,7 @@ static void test_spinner_after_recovery(int fd)
>   
>   int igt_main()
>   {
> -	int fd, configfs_fd, configfs_device_fd;
> +	int fd;
>   	struct pci_device *pci_xe;
>   	bool vf_device;
>   
> @@ -228,14 +240,15 @@ int igt_main()
>   		igt_device_get_pci_slot_name(fd, bus_addr);
>   		configfs_fd = igt_configfs_open("xe");
>   		igt_require(configfs_fd != -1);
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		active_configfs_device_fd =
> +			igt_configfs_create_device_group(configfs_fd, bus_addr,
> +							 &configfs_group_preexisting);
>   		igt_install_exit_handler(restore);
>   	}
>   
>   	igt_describe("Validate i2c adapter functionality in survivability mode");
>   	igt_subtest("i2c-functionality") {
> -		test_i2c_functionality(configfs_device_fd, pci_xe);
> +		test_i2c_functionality(active_configfs_device_fd, pci_xe);
>   		drm_close_driver(fd);
>   		fd = drm_open_driver(DRIVER_XE);
>   	}
> @@ -266,9 +279,9 @@ int igt_main()
>   	}
>   
>   	igt_fixture() {
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   		close(configfs_fd);
> +		configfs_fd = -1;
>   		drm_close_driver(fd);
>   	}
>   }
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
