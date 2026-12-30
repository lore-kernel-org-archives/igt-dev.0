Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44217606A335
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 11:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VvhoWRqK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 957F110E073;
	Wed, 30 Dec 2026 11:41:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7352210E073
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 11:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798630798; x=1830166798;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=X++O/mPqYzaH61+jbLxaHO0KSK6JKxdRy0M/hlvadBs=;
 b=VvhoWRqKEO/L1l6joSc3nzicfdZnDcsuoZcgo2kKyfesXccgyHIzAnD1
 mU+Z150lI3xgh/9UxK6/6C4gWZePC8Mb3DipRveXPDgpO4PQTu5beOtkG
 ohdGk28gwVXhRGUbdbM3phpAC2qPeP58vKaImT2kTZ8BYZmyXDiv4cqWK
 6ssDwP1B8SV4+8zQMXdHTFCn6YMLD58hYPzi1kE/zaWXnvOQBe/pZts50
 6FpBjnkKVrGjmpXkHWl8xOdweUz/8xIMZ8h4VjeFlUhQo37LGCB7Gh1fz
 Ifo7RnwlOVYTysFf+lN3Ax0ikRQ8BAatsiEgnckWfwAmbhwBEZ+2w8rlx A==;
X-CSE-ConnectionGUID: BVpc/I7yTHKWuKEfVEcLLw==
X-CSE-MsgGUID: Bjx+HZHNSeO9tpn5UgKLbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7556257"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7556257"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:39:57 -0800
X-CSE-ConnectionGUID: lZdTvDM1Ra2lu0gxrPKJnw==
X-CSE-MsgGUID: VnN9O4zbS1OyLv+ex+Ueiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20337392"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:39:57 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:39:56 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 03:39:56 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.34) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:39:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kxFA8B2D4yQwhIgJLC+H9PZD2gTNP0Yd3PU4YIMDgz37qwBG2hrS9QokeNl2TGNXlcXqw2TOPxW6nFV7uZOaVXf40KcNul6WndZBC6SyR731/qd/blFGzG1WwfNiJPymCi92nhuIf1RELOCcXTixzlcc44XQp32fSO2uVYmBt5B09BhA5S5GprBGVJP4i7/Fg8gKdWv2TdxumGgsEriA+Oio1dei2lyuQRXr/8882If1AKSJeqs6P5Jn54LWdAq7Dzqbzs7lzGpzL8lK/j7ar/2bvVotYrI94rq5eN3+teMlzK45F8WiCOz7/fwXlyVMDbOlL9WzU8+a5LEsFVbWMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X++O/mPqYzaH61+jbLxaHO0KSK6JKxdRy0M/hlvadBs=;
 b=IgJQ2YrlwYyT5fFAsKmBQoIBNJUvQiHIw5/JutZE6OUl7bEHAe6TkrEs1NK9kBFLYIGclUaMIgd1QeHrLBIJpmb8gnnltrfjyZ+huoE/dwwqjfRAR+UHUSNGLZCHPj/GjFr16rpGqOZgxyEDATLFecWtbMsYDVKwXwpygqk7ktQPjDF266TwRzWpL/Prrk2MEXEBVDnaGkgC227ivwQ8QZTA4LwT84TD6cowPn2CZbr4soJTGKmgY7f7Ry/TsUY0RJSZwRhEKyfiB2419GVJXb/2Wz8gWguRcNXz6co8RLqlYiUCX+wdIOQTG5if8LdNHMj74sQ5Iy61Wm8y4lkyAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by MW3PR11MB4603.namprd11.prod.outlook.com (2603:10b6:303:5e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 11:39:47 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 11:39:47 +0000
Message-ID: <2c17640d-76e7-48ab-8d7f-655bbc52b95d@intel.com>
Date: Wed, 30 Dec 2026 17:09:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] tests/intel/xe_survivability: Skip
 i2c-functionality without Xe I2C device
To: <himanshu.girotra@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <ramadevi.gandi@intel.com>
References: <20261229173920.70307-1-himanshu.girotra@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261229173920.70307-1-himanshu.girotra@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0122.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::12) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|MW3PR11MB4603:EE_
X-MS-Office365-Filtering-Correlation-Id: 46466d23-2698-42af-1897-08df66699b29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 7jk/vtK3jbyiW9ZKgpIxn4QpjAYGOC6TyQZW5Jx9PG5KBbONCGF80i2LCT8bP7McAz3+sYmbFpIWffRXKhQLhE0+eABBH1htrdQvgJeY40b1nzLeL+lVY41haVjjqczyNiw5z16kLNDt1tWtlHLMuK6ky8NJxpeL7Rfa/UWqoHhc2neMP3M9O89YM/WVrArivByPqOrzudiubS8uzlzHBHmQx0oxsf0+8WJZmB2KgP1q2Yo8zl2RgZ7bACrsbh9xYJ7WiauTFLFZTH2Quivmv+dbJdZvjJVXUHtLtc75A23GLGBH+CbzgPDusQ+C7DVZioqc9LDcNSKuWfGTWizSwbdEqdXBcSY3VtFz6skCrTXx6a1N9Lq7xFLmxZQ8YzPLgKVpcTir3A4Jniafmb6/fc2o4ExmDAlv+xQaSZe3EOx/qFszTxYFsMtnvneozHGkQkoCMRIac2q3WJ/VbQOWjU/rHcn0n+TPY2QGPUTfxhQ9i8UMmNsWNI2XjjwPyP2viD4hTtvMS9MJ5yyHrzkN+THPpYsIniFjUu3iDHCwvj/CP+viJn5QoQ0sSHl+9SyOziHyqq0w6HqGDXdvvcUjSbmWlfPHhXMK0vKCNvceiQ1kbOxQInY5/ltiNjqI+y9k8bMbV66xtROSTdmgv9texUkn3K6QzaesKKSErerhQ3M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dE9QSGNsZHpLd0VkNEtYNll2MFdCdzNrY2MyMnZlWUpnWnhEV24yZCtsUDNK?=
 =?utf-8?B?UDQzWlZ1SUJoeGFwNkxROG5xVXNUNm1sLzV5ZjhoZnpQV0MzUmJxVk9Ca1pz?=
 =?utf-8?B?TmRVa0RpWHQ3bkk5SlpzaHZ6QkVOWjNGaTN2L3MrRzVmMWR5emMyUEVmWmFz?=
 =?utf-8?B?K0J4Y0ZGOTJ0TE8yT3dBWnV2Sml4anIvRlVyRWo4Sk9OL1BJRnJaRkNxSFBS?=
 =?utf-8?B?VnY4T2VnNldYVFhHbG5SaVZHbTdmalNuMCs1c0w3M1A0blZ5Mm9uVzBNZUFI?=
 =?utf-8?B?MU5FeUsvcUpKdGRTRDErOGlzUnd6M0JnZnpZclIxNmhZU3p3TjMxNGVnbEtN?=
 =?utf-8?B?OWZISGIwdnZMZzI1ZjNwQnRFR25aNzJKd1F5V0tCRVNvZERwb3J2bE1MaW44?=
 =?utf-8?B?dlp3S1lZQklMVHhLNDUxbVVpc2J1ak9TUmRuUzdSNVlzMW5OVFlPY0prdEpo?=
 =?utf-8?B?Rkd1d2wyZGZDUkJvaGxGRml0WkROZGZONk5wV2hCRGJaTEVJcmRMZHdYSWYv?=
 =?utf-8?B?UndzbDVyZXloTnFSdjhXcG5TWTdTYlNCaUFETEpQS3ZGK0Y3aDJtNFZjcXcx?=
 =?utf-8?B?Sk9nU0JvNXN1cDdnTDQ3KzhmeDU0UGlKVlVzekNGNldiS2dMS3dvNkdoWkVF?=
 =?utf-8?B?Vkp1WjBhbzZidXQxcjNNS283aU16U3hqUjg2ei93WFVBVGZiZ01YQnhWZDMr?=
 =?utf-8?B?SmZsc1dRU0pyUXhpNmtTT0ViYUczK3dJTEk0eTB2bWpkd2hGREo0TEE5YStM?=
 =?utf-8?B?TjFtT1Ewck5ZZ0RIM25uc3kxaUNSaGZPMERNWTVxbUdxdE9qVEZmakx5cWVH?=
 =?utf-8?B?Q0RLamM4Y3B5TDNoZFFCSVdQdVFVNVNQSVIzSnVlTERnNXQwRkJObkZMSXpv?=
 =?utf-8?B?d3pBVlQvVmFRTldWUGZncjhKYnA2UWtDNnAwa3Y4OEpyREhMOEVUVmxhVjly?=
 =?utf-8?B?VzMrSmRBQVBLSi9vNzlKN2hReWE4NVNDWmJpREgzQUVtN25HcFVkRmJDQlNw?=
 =?utf-8?B?Qk1SQXgrdHF1c0t4RkFybnRlNStFcFlmaWlnN1FUbWlGZUVSbHVIYnpleEo1?=
 =?utf-8?B?dkhTeDFsbXRQRmpvUVJ6b2VuYVhTVTAzdmdaYUtwUjNtNmlFTi94aW85S1JU?=
 =?utf-8?B?V0Q5VUwvaGdKWlRNcEJleXNXc2ZqRHJPUk1JbW52R3crVFUwK1lZdUhWRUF0?=
 =?utf-8?B?MkZHV3AvL3ZsZnY4SFArbStmOGRaUkIxVFZUOE5kbXVMMVZqRHJBYU5HNmti?=
 =?utf-8?B?dTRRVGk0eUdJSWFTRGFPK3NLZmFBeDhhODVScldUSWVTeFBnVm8rM3k3a2pG?=
 =?utf-8?B?SlVrSFh2UW1OUU1ZZ2EvTXhJSVlRemdaN3pCcTg5dUt6ZEJwRld2Y3pMY2sz?=
 =?utf-8?B?MDAzVDEyVjdJQnlOTHltZ0tSd29xaFJBZnhzWjl3aXhLd0tvSTdpV01wU3l0?=
 =?utf-8?B?YUJMNnFYaTVIWmtZUkIyYlFZSXd0U0dpTDhWTEdiOHpteDQ2ZHErQUcrTVZ6?=
 =?utf-8?B?dW1mT0tIQXRPMVlNR21icmpzTmw1Mm1aak9qdkNCekJiQ2cxeDJ4eUtsdmhH?=
 =?utf-8?B?WHllZndOVjhhN0pTZjZNNGt0bFlSWmJGREF3MnBQdFRlUi9RYjlmWkt1dkhv?=
 =?utf-8?B?VWJDTVZGSXJsbjVDeE5LOUpRTmhCSDc2cGUzTmx1Z0VTUTdmOWoxUTJEZ3Ey?=
 =?utf-8?B?dnZpOWg0ZEVuOUZsSSthcHdhek95U251YXlPRXY1RlEvQzZFcUNRMTlNZTYr?=
 =?utf-8?B?WHVwVWtZODd0QUpQZU5qS21oT2dIYU52Tk9CNGpjMEJEaG9oS2tLSnVmdEpp?=
 =?utf-8?B?TXZkZXZieTRWWlpwb2wxcnBOTWNpaWk2STlmd29IWWRwMXlpWUJEOFNYNnVO?=
 =?utf-8?B?YlZkbnVZOWNyYzkzNFY2bWNXV1d2RVdaVjVyL2ZyV0xQMjdZSjlZN2pOallF?=
 =?utf-8?B?WVJWWFVmQTJzYndBQ1JhTnNYcm9MbVRLMUFydG9NZmU1NFNtZHhDamlTaFdq?=
 =?utf-8?B?c1BrQ1pBMXY1dmF1Y2o0VG9iNVAvNTZKV3pHeks3YWsyeXJsdTVKNEpXeVlS?=
 =?utf-8?B?ZVZIaVVGNjdzUS9rVGtXT0NBYnFSZ0F2K2MzZkhnRVp5dVh6VnNlendRNWhK?=
 =?utf-8?B?eitVSExxRWM2MW1ZemxnaHI2NWhQbS8zRXVCYXhXY21oTUVsdEoxSUdWZ1N4?=
 =?utf-8?B?aXZVMzlrT2ZTY1FGTGd3YTdrV0JDVENGVTBLcHpzUER6clU5NSszeXZVVTln?=
 =?utf-8?B?a015RUtQRU16b0htYUJmSEovMzc5c2ozRHNSMHZMMTljSzZMemZhTFRIUWRa?=
 =?utf-8?B?b21NY0REb2txcDhXV2FUajBvUVBaNG9RRy9UbCt2Sjg0VHJJY2Vzdz09?=
X-Exchange-RoutingPolicyChecked: CK7tjWHov+Rvj4YngEH8/7iMTvVE96SJrEmLcist+4z0tziHf3C4C2WQtpnSLIogXwr3bbGUG5o7O/CnE78IXsUTEa5jIGhDtRmwrAoQIOJwZpvfRhilXpvlqX2v4tyFdKgKZdP2OJIclBE0wteco9msMl0J2pfH/T4RzdN3nbEhBf+c19rw9vTVqOolNAskgS79QYznMpH/ow5SMr+qtrdzTvJ3a6bBfqD7vAGZVjg9FM1KEbVa2wmb4SLDvCmU/vJn23GZdgoR4tRtf9h6I6kTRwC8rbDo8Lw5z+DGrcUX2dzk92K6UWE6AxJ/GeVFT0rE/nykXhqcEZEwsHGCNg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 46466d23-2698-42af-1897-08df66699b29
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:39:47.3927 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HMdV2yFFZFmnYWW3EUhNl34wbGq4h0hjyh67gSnVk5adyF1DtkFEtL6fVv1qkmWXqhKgVlnGfT3ArBWDy0WTBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4603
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Himanshu,

On 29-12-2026 23:09, himanshu.girotra@intel.com wrote:
> From: Himanshu Girotra <himanshu.girotra@intel.com>
>
> The i2c-functionality subtest only runs its checks if an i2c adapter is
> found, and otherwise returns without any assertion. A system without
> the Xe i2c_designware device, either because the card has no AMC or
> because the KMD was built without Xe I2C support, therefore reports
> PASS although nothing was tested.
>
> Skip with an explicit message when the i2c_designware device is
> missing, and fail if the device exists but no i2c adapter is bound to
> it, so a real adapter probe failure is no longer hidden either.
>
> Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
> ---
>   tests/intel/xe_survivability.c | 38 ++++++++++++++++++++++------------
>   1 file changed, 25 insertions(+), 13 deletions(-)
>
> diff --git a/tests/intel/xe_survivability.c b/tests/intel/xe_survivability.c
> index 476802851..0afccfc9b 100644
> --- a/tests/intel/xe_survivability.c
> +++ b/tests/intel/xe_survivability.c
> @@ -127,6 +127,13 @@ static void force_wedged_csc_error(int fd)
>   	sleep(1);
>   }
>   
> +static void i2c_device_path(struct pci_device *pci_xe, char *path, size_t len)
> +{
> +	snprintf(path, len, "/sys/bus/pci/devices/%s/%s.%d", bus_addr,
> +		 "i2c_designware", (pci_xe->domain << 16 | pci_xe->bus << 8 |
> +		  (pci_xe->dev << 3 | pci_xe->func)));
> +}
> +
>   static int find_i2c_adapter(struct pci_device *pci_xe)
>   {
>   	char device_path[PATH_MAX];
> @@ -137,9 +144,7 @@ static int find_i2c_adapter(struct pci_device *pci_xe)
>   
>   	igt_require(igt_kmod_load("i2c-dev", NULL) == 0);
>   
> -	snprintf(device_path, sizeof(device_path), "/sys/bus/pci/devices/%s/%s.%d", bus_addr,
> -		 "i2c_designware", (pci_xe->domain << 16 | pci_xe->bus << 8 |
> -		  (pci_xe->dev << 3 | pci_xe->func)));
> +	i2c_device_path(pci_xe, device_path, sizeof(device_path));
>   	device_dir = opendir(device_path);
>   
>   	if (!device_dir)
> @@ -198,19 +203,26 @@ static void set_survivability_mode(int configfs_device_fd, bool value)
>   
>   static void test_i2c_functionality(int configfs_device_fd, struct pci_device *pci_xe)
>   {
> -	if (find_i2c_adapter(pci_xe) >= 0) {
> -		/* Enable survivability mode */
> -		set_survivability_mode(configfs_device_fd, true);

Could we add the skip condition here itself? If find_i2c_adapter() 
returns a value less than 0, we can skip it at this point. This should 
help minimize the changes.

Thanks,
Anirban

> +	char device_path[PATH_MAX];
>   
> -		/* check presence of survivability mode sysfs */
> -		check_survivability_mode_sysfs();
> +	i2c_device_path(pci_xe, device_path, sizeof(device_path));
> +	igt_require_f(access(device_path, F_OK) == 0,
> +		      "Xe I2C device %s not found (no AMC, or KMD built without Xe I2C support)\n",
> +		      device_path);
> +	igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
> +		     "No i2c adapter bound to %s\n", device_path);
>   
> -		/* Check i2c adapter after survivability mode */
> -		igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
> -			     "i2c not initialized\n");
> +	/* Enable survivability mode */
> +	set_survivability_mode(configfs_device_fd, true);
>   
> -		set_survivability_mode(configfs_device_fd, false);
> -	}
> +	/* check presence of survivability mode sysfs */
> +	check_survivability_mode_sysfs();
> +
> +	/* Check i2c adapter after survivability mode */
> +	igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
> +		     "i2c not initialized\n");
> +
> +	set_survivability_mode(configfs_device_fd, false);
>   }
>   
>   static void test_spinner_after_recovery(int fd)
