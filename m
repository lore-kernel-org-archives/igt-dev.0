Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E764D606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DtKZyZK4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C10610E31A;
	Mon, 28 Dec 2026 14:24:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDB3E10E64C
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798467712; x=1830003712;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=+BZFhl7gj3L33NTHm+iayk7+5zMcPhcyc28d1lCldTY=;
 b=DtKZyZK4WbiumM9RuRYBYu5v/U+WB9vBD2o2HoFk/jIzXG0OPwckbduH
 RjHdOeY64S94la2m9SgtMYKjsagHNfur0fMvoVcaFYrZUSsUp9lrgrqM4
 SchOe1fTDf5orfvHb0oRoUqC/6PImxo3HzTCaqrx+OV/mLT6kB/c8gbcv
 MNPn3ua+D6MdzQqznmYtWgrZ9EIzpuQavW1bycN35XHDeGh3VGaic+RJ4
 sx7u8G/W8wPM4p2J7Sp23lbHzs+njCix12PCA7/T298mdwnvvHpG1DWUT
 kafXDWHf2Er4/KXpq6SMC/11yqoZknuksSE0OtFrWNP6HWLvC8aTW8e31 w==;
X-CSE-ConnectionGUID: qBetRZTaRVKfluf7CK5VyQ==
X-CSE-MsgGUID: HPXj4L83S0GYZUfvs4y+BA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="2153466"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="2153466"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:21:45 -0800
X-CSE-ConnectionGUID: QfBAfer5TyOmr35pX1i7Qg==
X-CSE-MsgGUID: jozM4w9VTOmuDOgCnneLVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20521959"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:21:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:21:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:21:44 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.32) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:21:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bom+wfbSAJ0+ZoMKx+U2HE/0GnjcGu71H2+oGp4sGFHOm3M1gomm35Gw/UE31B6agzCVDBVECWvEiWTyq+CEgE6g6o8S2cfGUJDeWx/ycvd4/npB2vO3lfSQiNHZ7XV4RzShg5ZNuPuUAhMchiKg1MR4ppujxIBC1L4y096HrXFx/KcmNKRF2EgNBS16LbksVugcX29O5fkCmjVvDRhT3UbDpy3liFD7sOEBnHYJQLNX4OIhSKgbOy7QaJQ9Oy58SY9asOoC6zdI19INNY6zwA6P6G5NV0I8JDZRtfa2m02RMU1SEsjhsHY+if2SgHtxyb0eVC5ScUftuqjfqyhq9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hqT5amj1YpsOL0XuQVEPlkEMzQ+NFbGaOyCMWcfqLmQ=;
 b=UQF4KmOvmZqrrcja+GDUgQ0ZtiVHctGTKJJHHsRjoIKIUj63ZcDH/mJvfJqFKjroWoX5prYjnoNFQgUDMWpsOTlFRk7V0OmdWXoaoxMISJJbChMEaRqiM4k8OhdkOHeq9N0ZqE6oP2PG2AYxAQ6HVkpcdSj+uVljTbC1rZeCpvLzaGigjEbJeXmyzqYVx9L6mTtwkCwZn6bQQ0NOHX2xr81rRz87FTP4ydQEOmsLQqq2jP1dPxAgMy9W+xlAZxAeqdlbVmbWpAdLKmf0ugatmINJYzNiKbCgqTHBdELUR3sN/0ZmnYsjpx6xfnKSRuBum3lhJMWu6P9Fe6I2pkujFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by IA1PR11MB6243.namprd11.prod.outlook.com (2603:10b6:208:3e7::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:21:42 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:21:42 +0000
Message-ID: <012426b0-684b-4a05-a7a7-fa89cb2e1275@intel.com>
Date: Mon, 28 Dec 2026 19:51:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/4] tests/intel/xe_ras: add CPER section descriptor
 validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261226105806.1218346-1-ravi.kishore.koppuravuri@intel.com>
 <20261226105806.1218346-5-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261226105806.1218346-5-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0030.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:b8::17) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|IA1PR11MB6243:EE_
X-MS-Office365-Filtering-Correlation-Id: f441c7d4-bae9-4089-7ab7-08df64ede4e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261102123227099003|261028144727099003|261022113327099003|261022075727099003|261022115727099003|261022105027099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: uSQZl4H1WwupBxyHiYeLaFRRZmeZwIRsCeyjREQPHxTy1WzsRGUKNqfT5uhmS5x0X+gL36m3k5ZsBE0VeZunXxsJLjAF9fJWRxoinzN3GLgRp+COQxk4PQI4WmvlHcCJ+ntb5yF4/gpFz5mjrwHVqZtbHtFyf0IET9CUnXP1TMiu9jxe5wjp+dkiHe9KRf9ARCufc+y87JHs4aCuxI2KbDtfL8ps15vhdTMoJJLUqjjW/9WBIyaNwrleVxUXXkivQ9604tduxdRWbnryIBBXn2GtfEmryn5VftqvhOv7U5G8mDNKX7shoE+CTairvp/r4xgFVUDwK/tvKT0QQlVv6c0t0yLu9rB+uvxSw44nO6mW5lfurbFQc902O3e9rmz0ly3fukT6JhofSainjZNNHTpiMjleEsGe6kakZPc5yS3i0Y+EQRu5akC9pST2TQIyCTXutjw3X4Kp17tc1fyTny+NLpZHrixOwAbcbEd+3YNSnxr/eoKr9m/FvzcdoxBbHqmfVovf4kjtI1PYVvyuNITUlfnLQK6DDUAv0wErPqDYh072cWU+gl0qYNCAJNzCfWoi1nRDotIwH9J/dIG8fbiYP85ZUFRolyg4kaGq/lwTnj4gYJEQz9U/VORl5UPT7WAuYKgRneRt/l3dx7DscLLF2w/3PL4hd3C3RgDkegE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261102123227099003)(261028144727099003)(261022113327099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a3QxbDZOVEFPc0xYVVpiTzIzcG5Pa0VIb1ZKYjR0RXFUd3lhS2NzL1QxcUNS?=
 =?utf-8?B?bXRCa1NBT21VMy9XRktBWG1KUmRMRVN4N0FLcmVTRTA5MStZVnhYbzdINzRj?=
 =?utf-8?B?eGYxNU50cFZpUVFGTXRtK21CMTY0cERSeUVEWGZ2QWdHOFJEUlpINFg5QWdC?=
 =?utf-8?B?WUlncjdCSVRHaGdtaWVSK2VkU1BsTGJBWTR4N0I0ZmlDRDUyZVpRL01URldz?=
 =?utf-8?B?T3pmdzNFSENOZlR0b0FpR25PUXJWTjNubllWU2MxdW9mZmgrd0FyeFZuVEVN?=
 =?utf-8?B?bDlkeU9OalpWbDgwMnhGOFRwWjQ2cXpjNGZrMmZnRm1BbnBKQ3IrMlhOR1Jr?=
 =?utf-8?B?bitPdjQzbkNscTdDdnMwVlQ0Qmc2a3pVck9SQTZFVUdWbHNmWDRSZFduREw3?=
 =?utf-8?B?U2ZFTW5MSjVMcHUvUmdkcHEvSHJpVitjQ2x3WUcvMmRaNWtkeDNkOWowMnJj?=
 =?utf-8?B?WlVNU2t5WUtwam5BNnVLUll5NjlabExNa1BGcThyTUZKWFE1ekpraVhZYWcz?=
 =?utf-8?B?WEFDS2toeFBUbmpxY3NOSjlSYkpudm9vYWY0OXpTb3pDVzZ0anNlZUFXcXJ2?=
 =?utf-8?B?Y2JDN00wcTdwSnlBUkVmc2JMTklJeEJyUGFuaGl5VEJXZnYzS0JPbGUvNGxl?=
 =?utf-8?B?ak50SkdFdElDUUtTNVZXRkl4b3QrK3lhTUwvT2pTazkzMzh3enY4NzFWc0dZ?=
 =?utf-8?B?YWdmeE5vSjlHTnRyaGgwN2ZmUzJzWFU1MmVjeU1RU0QyOUF3YWxIMnQ5STNp?=
 =?utf-8?B?dlZuOXFMZE5nRThOcTJoUHJWZTZXQ1BsL0w3bmh4MEtJaU5YUkordXJPcXEw?=
 =?utf-8?B?VHZqek1qODY3QjFVS1pkQ1lnbHBYdWlWbmxjMzEyRTdwRk5DY0ZtNU9tYWhr?=
 =?utf-8?B?aGtYV1pvTGk2ZTZaMi9iYlRJUDhFaVorRjIvYm9OSXFtZzFZSVI4M3hrRDNl?=
 =?utf-8?B?RVVnS1UxeUFqUjR4dVF1Ty9NNWZoNFFBL3hzRW94ZlV6RURWbVUzN3Bya2oy?=
 =?utf-8?B?aVJJTW9ndTFnMllwNEJ1TjFJZlUwa3lKUTJzSGppNlAxVU81cUp4T1B0OHd2?=
 =?utf-8?B?MnJRZk9IeU03RkVMYnBUS2JoVFViczVsV2dpUzVGajR6T3g4aXgwWFNTYThy?=
 =?utf-8?B?WFZiSFM2SHd5Kzh1MVF0QjFPUDRUQkM0NzV4WVdIOUx6TUpjaVZsWHQzRjls?=
 =?utf-8?B?OURrU2lkSEpoQlN0OWZJdkF3Z3JKVml2ajZSSXFPUGNITEt3RGdTV3MrQ0FU?=
 =?utf-8?B?Z0dkYjNOV1U5dWloM2Q0Mjd1QzRJZTkzZi8vczFzTGhPcHUxcFZydGFlY0lB?=
 =?utf-8?B?NHd5SEJVSUdUSXpxTDRldTNZTEZQSmxIbUFLWjVnZ0hPTEtrcG1mZlZxM1NQ?=
 =?utf-8?B?TDM3cDBVR1F5WllqbEl3NmJ1ZDdqTXI2MFBSNWowd2lMazRzVjBJTmZuMG9x?=
 =?utf-8?B?V2JvUXdlNnd5VlVSVUFiaTM3UWdaa3Bxbno2RlJkZ3pwSmNRclNVU3RDSjJN?=
 =?utf-8?B?ZytlLzVueWFVdklJUTJoU3Uvc2RwZEpEcExCMVBjYmE2WHEvdTJPSVZjVlVa?=
 =?utf-8?B?REpGbkdkK3o0cktPM21VSlRZTU5jQTJ0WHJRSDhqbjFIeU9GTzViTGlHTTJq?=
 =?utf-8?B?bjkySStSVTA3NXlWL0Z0UFBDYUZhWkpXSk9iaUhsN2pPREVydExIZ3hnS1lk?=
 =?utf-8?B?UDNtak4rZVNSWTJ6UWs3QTNzZ0VSbk9scTRwYlR6Wm1WSXpXV2I5SlV3dzJz?=
 =?utf-8?B?SmVjdC9ITFdiQXJ0MHVqS2Vxc0I5ZERZQzRGVXlqLyt6cytUWTF0UGlHT0Zi?=
 =?utf-8?B?eHBJTkJWYkQyMDVLM1Q3enNkYlJ3N3cxYXZ3c3FpNTNzZjlpc0Vjd0VEaDFX?=
 =?utf-8?B?STB3ZjZMaWdSOEkyUnJZSElhMTF3blBGeGZuTXhsa1NLMUVPMXozK0ZmY29m?=
 =?utf-8?B?QmVZcWVCVnFROHNYOC84cTlFcHg0RVNVWnMxOFduU3IrSHJ6YStGL0pKTU52?=
 =?utf-8?B?U1FNUHNTNzVJdy9WSk05SCthSEVoaENTeVMwenhhUi9CQ1crTlVUdzdLTmo5?=
 =?utf-8?B?S0NXOWdoaGZneHVtWmtFVW04cVdzdFdld0NnazN6OEFETmVuVjh4S1F6bUpu?=
 =?utf-8?B?NWMySU90VWVVNVkrcDI4Yk1kVndXcFhWTmE1Ky9Pd2I4eW5XcXNPNXdEMnhB?=
 =?utf-8?B?RDJtYU4yalRMUkxsVTlHWkdjK3dIampyS1BORDJlZVIxM3lSR3poWG5PZ1JK?=
 =?utf-8?B?NXY3b1hyYUhtZlBUYkNYSWNEUHRiS2pEdDZUWW9VZ01WbXcvNjcyQWlmeEZG?=
 =?utf-8?B?QXVmRW95NVhNY0tXOWU4bk4wYlpmZjF6OWxaKzJUMjJKTGJRNTRSZz09?=
X-Exchange-RoutingPolicyChecked: YPQE1zffpVMHNW/cdBNiieRgbWbFVA9uCaJPaL6Gnd7MQAiMFwDFgkaz2Y/ZV69JFHcafBeCTFZ/y21rR4YsrRd+wSXNfRSobxAmIEo4PeuRwnpMAEhQE+gKJAU00RK+MbtARN+T6/7JO+JBifZHheWrk+ntNgw+u8X541SvBJa1n8LN823OK8tStu5XYGpHBIC9sTXdmw54XyTtptoX8XmsH1wEQS4yV0GXHR/cfqksVX1T4GLXAPcUQJ660wxJcVFYMshvIRXj+1QZLxNZxvDwAJdIHh9cNA+/MvRkBikiO8WqZQhWv9hGj/zATYkZOVoFsZinujhXa8uXn6AK3w==
X-MS-Exchange-CrossTenant-Network-Message-Id: f441c7d4-bae9-4089-7ab7-08df64ede4e6
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:21:42.1469 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wkt/ePuecVEaK4ne5yZpaNctKK5oSBe4GgiG0tcL9gPPSA5FgbIlzLNInGPqjBGRhiYSLZG4iGcEo4BQrVzHbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6243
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 26-12-2026 16:28, Ravi Kishore Koppuravuri wrote:
> Add cper-validate-section-desc test to validate the CPER section
> offset, length, revision, section type GUID, and section severity
> fields of all the available sections.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v6:
>    - Verify all section descriptors instead of only the first (Soham)
>    - Cosmetic changes (Soham)
> v5:
>    - Moved the CPER section descriptor test from xe_err_injection.c to xe_ras.c
>    - Cosmetic changes (Soham)
> v4:
>    - Move the common CPER record capture functionality out of the subtests into
>      a get_cper_raw_bytes() helper (Soham)
>    - Compare the section_type GUID as a string against
>      INTEL_CPER_SECTION_ACCEL_GENERIC_STR instead of hard-coded byte array (Soham)
>    - Release acquired resources on error paths before asserting on failure (Soham)
>    - Replace numeric constants with macros
>    - Align all assert messages to a common pattern
>    - Cosmetic changes (Soham)
> v3:
>    - Cosmetic changes
> ---
>   tests/intel/xe_cper.h |  14 +++++
>   tests/intel/xe_ras.c  | 130 ++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 144 insertions(+)
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index 3ca1452d8..a1745dac2 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -26,6 +26,7 @@
>   #define CPER_RECORD_SIG		0x52455043U  /* "CPER" */
>   #define CPER_RECORD_SIG_END		0xFFFFFFFFU
>   #define CPER_RECORD_REVISION		0x0100U
> +#define CPER_SECTION_REVISION		0x0100U
>   
>   /* Byte offsets of CPER record header fields */
>   #define CPER_RECORD_SIG_OFFSET		0U
> @@ -35,10 +36,23 @@
>   #define CPER_RECORD_SEVERITY_OFFSET	12U
>   #define CPER_RECORD_LENGTH_OFFSET	20U
>   
> +/* Byte offsets of the first section descriptor fields, which follow the record header */
> +#define CPER_SECDESC_SEC_OFFSET	128U
> +#define CPER_SECDESC_SEC_LENGTH_OFFSET	132U
> +#define CPER_SECDESC_REVISION_OFFSET	136U
> +#define CPER_SECDESC_TYPE_OFFSET	144U
> +#define CPER_SECDESC_SEVERITY_OFFSET	176U
"SEC" and "SECTION" are mixed . Could one form be used?
> +
>   /* CPER error_severity values (UEFI spec Table N-3) */
>   #define CPER_SEV_CORRECTED		2U
>   
> +/* Intel Accelerator section type GUID string representation */
> +#define INTEL_CPER_SECTION_ACCEL_GENERIC_STR \
> +	"ea9d8f84-4258-5227-8028-b9b13e6d58b0"
Keep a comment regarding the origin of this GUID.
> +
>   #define CPER_RECORD_HEADER_SIZE	128U
>   #define CPER_SECTION_DESC_SIZE		72U
> +#define CPER_GUID_SIZE			16U
> +#define CPER_GUID_STR_SIZE		37U
>   
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index 28bbc9136..6da2010cd 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -635,6 +635,26 @@ static int get_error_counter(uint32_t node_id, uint32_t error_id)
>   }
>   #endif
>   
> +/**
> + * cper_guid_to_str - format a CPER GUID as a lowercase "8-4-4-4-12" string
> + * @guid: 16-byte GUID as stored in the record
> + * @guid_str: output buffer of CPER_GUID_STR_SIZE bytes
> + *
> + * The first three fields (4, 2 and 2 bytes) are stored little-endian in the
> + * record, so their bytes are reversed. The last two fields are in byte order.
> + */
> +static void cper_guid_to_str(const uint8_t guid[CPER_GUID_SIZE],
> +			     char guid_str[CPER_GUID_STR_SIZE])
> +{
> +	snprintf(guid_str, CPER_GUID_STR_SIZE,
> +		 "%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-"
> +		 "%02x%02x%02x%02x%02x%02x",
> +		 guid[3], guid[2], guid[1], guid[0],
> +		 guid[5], guid[4], guid[7], guid[6],
> +		 guid[8], guid[9], guid[10], guid[11], guid[12], guid[13],
> +		 guid[14], guid[15]);
> +}
> +
>   /**
>    * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
>    * capture the xe_error_cper trace event and decode its cper_raw field. The
> @@ -842,9 +862,112 @@ static void test_cper_validate_record_header(int drm_fd)
>   		 sig, rev, sec_cnt, sev, rec_len);
>   }
>   
> +/**
> + * SUBTEST: cper-validate-section-desc
> + * Description: Validate the CPER section descriptor fields in the
> + *		xe_error_cper tracefs event.
> + */
> +
> +/**
> + * test_cper_validate_section_desc - get the raw CPER record with
> + * get_cper_raw_bytes() and validate each of its section descriptors, which
> + * immediately follow the record header. Byte positions are those of the first
> + * descriptor; each next one is CPER_SECTION_DESC_SIZE bytes further:
> + *   bytes 128-131: section_offset >= CPER_RECORD_HEADER_SIZE + section_count *
> + *                  CPER_SECTION_DESC_SIZE and < record_length
> + *   bytes 132-135: section_length > 0, section_offset + section_length <=
> + *                  record_length
> + *   bytes 136-137: revision == 0x0100
> + *   bytes 144-159: section_type GUID == INTEL_CPER_SECTION_ACCEL_GENERIC_STR
> + *   bytes 176-179: section_severity == CPER_SEV_CORRECTED and equal to the
> + *                  record error_severity
> + */
> +static void test_cper_validate_section_desc(int drm_fd)
> +{
> +	uint32_t sec_off, sec_len, sec_sev, rec_len, rec_sev, min_len;
> +	char guid_str[CPER_GUID_STR_SIZE];
> +	uint8_t guid[CPER_GUID_SIZE];
> +	uint16_t sec_rev, sec_cnt;
> +	uint8_t *byte_arr;
> +	size_t len, desc;
> +	unsigned int i;
> +
> +	byte_arr = get_cper_raw_bytes(drm_fd, &len);
byte_arr is leaked when any assert after this point fails, including the 
ones inside the loop. The record-header test frees before asserting. 
Could the values be decoded first and the buffer freed before the 
checks, as in that test?
> +
> +	if (len < CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE) {
> +		free(byte_arr);
> +		igt_assert_f(false, "CPER raw dump too short: got %zu bytes, min %u\n",
> +			     len, CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE);
> +	}
> +
> +	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
> +	rec_sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
> +	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
> +
> +	/* section_count: bytes 10-11 */
> +	igt_assert_f(sec_cnt >= 1,
> +		     "CPER section_count too small: got %u, min 1\n", sec_cnt);
> +
> +	/* Section bodies start after all section descriptors */
> +	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
> +
> +	/* record_length: bytes 20-23 */
> +	igt_assert_f(rec_len >= min_len,
> +		     "CPER record_length too small: got %u, min %u\n", rec_len, min_len);
> +	igt_assert_f(rec_len <= len,
> +		     "CPER record_length too large (truncated record): got %u, max %zu\n",
> +		     rec_len, len);
> +
> +	/* iterates over each section descriptor */
> +	for (i = 0; i < sec_cnt; i++) {
> +		desc = i * CPER_SECTION_DESC_SIZE;
> +		sec_off = byte_arr_get_u32le(byte_arr, len, desc + CPER_SECDESC_SEC_OFFSET);
> +		sec_len = byte_arr_get_u32le(byte_arr, len, desc + CPER_SECDESC_SEC_LENGTH_OFFSET);
> +		sec_rev = byte_arr_get_u16le(byte_arr, len, desc + CPER_SECDESC_REVISION_OFFSET);
> +		sec_sev = byte_arr_get_u32le(byte_arr, len, desc + CPER_SECDESC_SEVERITY_OFFSET);
> +		memcpy(guid, &byte_arr[desc + CPER_SECDESC_TYPE_OFFSET], CPER_GUID_SIZE);
> +		cper_guid_to_str(guid, guid_str);
> +
> +		igt_assert_f(sec_off >= min_len,
> +			     "CPER section %u: section_offset too small: got %u, min %u\n",
> +			     i, sec_off, min_len);
> +		igt_assert_f(sec_off < rec_len,
> +			     "CPER section %u: section_offset too large: got %u, max %u\n",
> +			     i, sec_off, rec_len - 1);
> +
> +		igt_assert_f(sec_len > 0,
> +			     "CPER section %u: section_length too small: got %u, min 1\n",
> +			     i, sec_len);
> +		igt_assert_f(sec_len <= rec_len - sec_off,
> +			     "CPER section %u: section_length too large: got %u, max %u\n",
> +			     i, sec_len, rec_len - sec_off);
> +
> +		igt_assert_f(sec_rev == CPER_SECTION_REVISION,
> +			     "CPER section %u: revision mismatch: got 0x%04x, expected 0x%04x\n",
> +			     i, sec_rev, CPER_SECTION_REVISION);
> +
> +		igt_assert_f(!strcmp(guid_str, INTEL_CPER_SECTION_ACCEL_GENERIC_STR),
> +			     "CPER section %u: section_type GUID mismatch: got %s, expected %s\n",
> +			     i, guid_str, INTEL_CPER_SECTION_ACCEL_GENERIC_STR);
> +
> +		igt_assert_f(sec_sev == CPER_SEV_CORRECTED,
> +			     "CPER section %u: section_severity mismatch: got %u, expected %u\n",
> +			     i, sec_sev, CPER_SEV_CORRECTED);
> +		igt_assert_f(sec_sev == rec_sev,
> +			     "CPER section %u: section_severity mismatch with record error_severity: got %u, expected %u\n",
This line is over 100 columns.

Regards,
Soham
> +			     i, sec_sev, rec_sev);
> +
> +		igt_info("CPER section %u OK: sec_off=%u sec_len=%u rev=0x%04x sev=%u GUID=%s\n",
> +			 i, sec_off, sec_len, sec_rev, sec_sev, guid_str);
> +	}
> +
> +	free(byte_arr);
> +}
> +
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
>   	XE_CPER_VALIDATE_RECORD_HEADER,
> +	XE_CPER_VALIDATE_SECTION_DESC,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -856,6 +979,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_RECORD_HEADER:
>   		test_cper_validate_record_header(fd);
>   		break;
> +	case XE_CPER_VALIDATE_SECTION_DESC:
> +		test_cper_validate_section_desc(fd);
> +		break;
>   	default:
>   		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
>   	}
> @@ -891,6 +1017,10 @@ int igt_main()
>   	igt_subtest("cper-validate-record-header")
>   		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
>   
> +	igt_describe("Validate CPER section descriptor fields in the xe_error_cper tracefs event");
> +	igt_subtest("cper-validate-section-desc")
> +		run_cper_test(XE_CPER_VALIDATE_SECTION_DESC, xe);
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
