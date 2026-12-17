Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6178606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GI6bWQIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C8A210EFDD;
	Thu, 17 Dec 2026 12:08:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86DCD10EFE0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 12:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509264; x=1829045264;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=qkF7bkJur+KqXa774hNb2i1NtJ1sQHaFNwGU1eSTyOc=;
 b=GI6bWQIKnIv5mxQkbyW1j8G8xtRt7qK+VvGiFjTNrAwG8y2Tafy3dquS
 6KtA5G815Oz9al/erYQFr6aMLBBJyc6gcNJPQxzfMxu4f+0iHDV96Dyzi
 GhwYznK5GJTn2Y5LMSR0lwlI6I507z6faOodAEawqujemvwBBYml6bfhZ
 UahnXXfduHzDdXZjJVgIswMeljayb1XUFNFyRS3HQcnZtZo5fFcXJt5I4
 n2OwHsjwQGLw9VCwSfCdYJwx+f8P1n0L4WHt12I9PXC+slD8D0Y5OvI0q
 I8fJ7AWck3QkfZekBJrdANVe2gO34J8fgdkCVhQOeUyDk0mEQFWk/f8tk A==;
X-CSE-ConnectionGUID: 3JqrV3ieQm6mtiKZncgYJg==
X-CSE-MsgGUID: lL9q0upcTjeuZepZRnuUOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6533759"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6533759"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:07:43 -0800
X-CSE-ConnectionGUID: FnPLaNaXQNq66AH5MwP1Ew==
X-CSE-MsgGUID: axzPfVNXTRG+nRAFlf4HIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17894194"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:07:41 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:07:41 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:07:41 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.7) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:07:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hkXmFDrd6adHVfxMP8h4NxVCLVqkN1QE6E4h8JxImUjXLUQrqwF8hjRF3zMSAmJvsDd8ZGFS/9h9xAX7VB5Migw79kN9CwHXXrzLwOlGb8erJlx7XB9si7LzobjNqrW5E90o50wFKGaC+bGzhAlvLEzV3tDoqLX36h3bxARKGvpLOnD926Sn6e2YvL1DmBPfp4TEN5Q2zxLAF0aGL7RaXuCe0XC3YUolqKXbcb2oUul4GgRseCI2K4PZ6k+YUT8CqqAhRODAf5LfzyA1lCiVatEqOSZLWLcrcwO/e2TQFrOzo9TafuIwdGxq5fwizlmI3H7C4oHdCXYLf0HO/e2BtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qkF7bkJur+KqXa774hNb2i1NtJ1sQHaFNwGU1eSTyOc=;
 b=BYGjl3ReCdFEs7oDcgn8pCv66wmzLiDkRNtm4EU5V8teZ+bJzJaOaH+67vTs4YktlaGXzMk0xrNTeKrTyM+0f2PaLsVRy+FGW6A5CImVDgVUXEVCxnc5sV6rrgV9sJi+7x/xr+Y3A5nJ0O2uHlxA5Zitlrd/1s+P0gyDJSjNmPWSlzB6r+6u3gIlgb/7QrFS4nbHR5iz7JtupeuAYoMihu/96PkbvpdXItZSPlnIGfaPXL/SbL60ltmjfcbQBRWWNut/jzsDE8seqGrvxyAWV0kJVooM6KvdRahohotZz8hSshX3/EqqWP5Qmzgt+29/dlsNixrurHc+utvOX+CXpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8019.namprd11.prod.outlook.com (2603:10b6:8:12e::18)
 by AT6PR11MB044526.namprd11.prod.outlook.com (2603:10b6:170:110::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:07:33 +0000
Received: from DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801]) by DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 12:07:32 +0000
Date: Thu, 17 Dec 2026 13:07:21 +0100
From: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 3/4] Use ARRAY_SIZE() instead of open-coded
 sizeof(a) / sizeof(a[0])
Message-ID: <ayPPgIaKV2owedTM@kniemiec-mobl1>
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <49cd08b03860354bf38d49bb28e1a42279926a35.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <49cd08b03860354bf38d49bb28e1a42279926a35.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0102.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::9) To DS0PR11MB8019.namprd11.prod.outlook.com
 (2603:10b6:8:12e::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8019:EE_|AT6PR11MB044526:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b4e3529-9a6d-4afb-876b-08df5c365424
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|10067099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: yIvxNoVxRK5O96BOvIqGShb84KvhQZjxXb9xELyGWuwccaGOlBWX19/z/eTqx8nj9SRH/w1X41+uWKuqf1zNQUto95t3xoWLLjs4tOKzCP1nrDsr03/y9OThGIuHFImS8i4yGw1Fo9kGBLmoERKofMX+uI/y5+F2MT/8GLOsNE8NOwwjyEyNsBzhd2wK8oJmySxd1aWQio8zSgmPDn3/BZlRgCCT5UAFu6cIIQ297A11o1q93DT3hLknVQfYU5RDMMUh5NaTu7sfOlO+R6OyswoArJQhBoxbtoRALmWupSNJ0aMHOroifaFQi4ZhZo9qp0QuMuVV5wqoaBjZ9RPhS8Ot+KJz2ev7mWDlpI3tQrYZegfiQFUXhhDTv9ZwYosHvNRbbP2aBqupsoz3Mu9ywxqPXpeA+6oNYfSHNxqJZI7ouvRJgp+ZSROAd8fI0GvB5eltspephKqPH9FdK2QuN1R/435VuwQja/MiaOHjoDXE6flkuB/pnsNpY0DZRfH02pP8vLb+lrS8fUULOHt1D/5IVXcgXUrxh/cclLnfAcThhi+IqgLMy8oCY+1BFeVTL7i2lxsAe19nXJ7Y0cMwwYR2NHWp7DTZKU6OjhH/zvi9nFQW6+a3QnfzrWRPjTK7S5IdSjFlvAO9oTknzaLFO1lgrGF4FUgA72CcXDRyMjI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(10067099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWlBaENWSHVoZ3BiSmJOcXNqeEczcGdqVVN3bHUrVHNXTU9Ub2Qwc3RZN3N3?=
 =?utf-8?B?N0pjQzBicmZwaGNhZEUxVDY1aHpDUmw1WWJydy9zQmMvWk1HcEcyOFk0YVRn?=
 =?utf-8?B?MlR5aWNYK1JGVWJId1k3YVBPODVKMUU5OE1pSVFrMEp5K3d2NVFuNld4SGFC?=
 =?utf-8?B?QVc5bXpGSmtWc2p2SXU3SFhYQ1VEWk9HQThGVGZMNWJsenNpWENieTZHVHN1?=
 =?utf-8?B?cFpMZnlUR0ZHeDdGdGJGZHZVZzkxaE5wenBIaXo1ZDRvUmRZNDViNlUrTzM3?=
 =?utf-8?B?djhWZjNXdWFtNEZpd2YrT2E5VzFYUHdYZ25NTXAvRllhd05OMVpwMC9OaXps?=
 =?utf-8?B?Mi9RT2gyV1c3clZMN1Vlb3dQK0V0Sy9OYlNYTWV6MU93SC9TUmtlQWlGcDBl?=
 =?utf-8?B?WGREaW9md0xHNHRSWHdybHV1OVJvVmJLaWp1cEtNR09zcmpkVmZPSHhDN2dG?=
 =?utf-8?B?SEUzUG5WbUxpUk9vT0U1VWwwK0MrRzJOTXJvV0syRlhPbXgrTEsvaXlIenlj?=
 =?utf-8?B?R1p2Q0U3QTlFL2p3elJxcDF1SHBRLzhUTWt4VGZGL2lkV3E1YkJxRzdqR09D?=
 =?utf-8?B?MGNGcGcxQlhwOUhDb29xdUoxSEJrNTZSUlVSSEVxbXp1WDRRaFgyaEw0WGZP?=
 =?utf-8?B?ZmRvV0hsYnNISGpEMWw2V0pFZWN4M1UrbDlpTmJWeE9uWTA4M3B1aGhUQWZn?=
 =?utf-8?B?MWRjSHE1ZDdzRm9NMUJ3cS9UV2JWaTB3OTNYNjl0bmxVN2w0WWJlRDJGR3hs?=
 =?utf-8?B?d0tYSHoybTFVamRRYzRPSDlFR0NObkU0VDFhMlhURjlwN2dtUmlLbVJ6Y1Z1?=
 =?utf-8?B?akFwUVdBUkFyT1Q5ZEVFT05vYkhpYkJYQUhLU1BOTjQrWmQ2di94ZzM2MGNK?=
 =?utf-8?B?OFVVQ0lYSysxak5mTUg3b1ZEQ1pXeG81cHJIRUVXZ2tOekxnRHl0T2xSc25M?=
 =?utf-8?B?Z1JSMkI4OHVXTXBBZ1RnYW1HWk9ZT2Fmc2h0L0ZKTUpNVWEwbnlnZEJhK0Fa?=
 =?utf-8?B?U3NTQ0YzUWIybXFHNkpCbVRXeUZkUGNBNUcyb1Z1MjRkZzVJRlFHbU4wb1Bq?=
 =?utf-8?B?QnpvZ1BLNE1YME5nZ1VuT3RwUGpVTGtyWWRYaU5KaVR2SGFoNWR4bGpBRzVz?=
 =?utf-8?B?QnZWRXJFS0pHaDVzcllQdXlWOWt3Mi9SVUk4RUdxVmQ2eE5IK2toNWFjNGhP?=
 =?utf-8?B?ZDZ1R1FJRnBVc25TS1ExQnJueCt6VkZFbm5rM2JsK1ZZV3pwMmlxM2hhL0JX?=
 =?utf-8?B?aEpNYk9zMm1meERNUjB4Q2VwaWpTZUVaMEFqV2g3NCtUUUVuRXpHN0R2dGhZ?=
 =?utf-8?B?UVdPTFNMU3VkS0ZPblJYT3owQ3p5aGs5bG9za0xOTXlTSW9DTGNBREE4RFZk?=
 =?utf-8?B?UXlmY2JIRmgvSSszWXRyTU5iNmNxVFdQVkNocjU0eGZoajRWWE9WN1pCNnFu?=
 =?utf-8?B?MHNubU1PSmxRTGw3aTVDTW9ZdDg3MmtzWDNGcmN4SGRQaWlmNDRWYTVxZEJw?=
 =?utf-8?B?Wmd6TU5aeFBqNUVRcnAyTHJaMmU2SzRUVUc0cFJEaGV5eGpOTmpXTFpvTzFN?=
 =?utf-8?B?bHFMYnVUalZ3aWNTMHpoTjliYlBCS0QvYXBFZE1UZDcxTTI5dUJFa09OQnBV?=
 =?utf-8?B?RXltdVZkQ3JWb1NGK21Vb1FnNHZ3dGgzUG5qWE1BRkNqbEhEejQzck80a0N5?=
 =?utf-8?B?UWo5VTlXaWE0NFVRRGZmaHlZQ0oza3JrZzdpSGhYc3A3U1c4elZZcUJyYngr?=
 =?utf-8?B?bi9JWW5Kamd2ZkF0NEVPY1V0NGpQaFYyNi9NS3FYMHFQbzlKWFdERnl3UXN5?=
 =?utf-8?B?Y3E2SGtkVG4vWWhvWXBtaVUrSmNwa1Z3SlkyUnBZQ1p4M3NvdEZhdGpjY0tr?=
 =?utf-8?B?ZFcwOStwNHh1M2FEdWtnbUFXb1BMWG93bWpwTEMrcFdZeEw0alZCdzFrR2pa?=
 =?utf-8?B?eFJIM2w5Mno2U0RJOWd4dEpSSG9hOHhsRDBJaTJ2NmtRcmZxZmozNjZUbDdR?=
 =?utf-8?B?UVlIQzYyZnZKWFFYbFpHdk9qZHNIWjBiYm1RaEttd2ZVOGFzSUFxTmRIZU1U?=
 =?utf-8?B?ZHVtczRZTEZuV0Q5KzhwNkN4ZDVhOHJBZ2FVVEIrNW1seVZhZkNkYmlYM3l0?=
 =?utf-8?B?NXVyKzhrNDRKZnUycnZMS09Zdkt4UFN1Qno4cUNSdHVQWG5wa2UreHhIeEFq?=
 =?utf-8?B?b3JSbDExcG83a2JwQXM4WHQvTDhLQUVuUlduZVF3VUNZU2tJVGhlNGw4TWVY?=
 =?utf-8?B?THJLWVN1S0tyTkx5c1BKd3Rtd3RxV0RXWVpoYnN6UTQ5OGRGY3dZTXlDT0hL?=
 =?utf-8?B?Yk9BU3hxdU1oaitISHpNWHpzZHpGK2VIdytGOFl4V0NWamJrcDZtZUNKRUh4?=
 =?utf-8?Q?7HcE30XJH6hsnRes=3D?=
X-Exchange-RoutingPolicyChecked: F97BEJZ8rU7c15lBWwgE7lOLCwOPvdPf54m07CgFgOSRb25YozfzXbG+wDTYG7MZALO7sKYyujdcoDacXTphhsOhvQ44/C50mlDYS0RhuZa+1GN3VK00TLTcGl+qKkxRYDh2ATFR/ON1juC79QjWttnozPYwZg3Y5dFtpYg/z1p81dm1L3QYOjZ/u/9n8UAWxoPKipqlsK9pDVmGCgkUqMnLSHMC3I5Hn2FzIyH8YktXJ3Y7COHBNhm0RFKiwGx4/5qX8Xd4P/+m05V18q8Pt1dTFAcmgzTOwSFznkDCxdlnrDXrgHVymhN/tg5OIFX3jKBI/RIevXKf6P7QuSes7g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b4e3529-9a6d-4afb-876b-08df5c365424
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:07:32.2233 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T/RtA2uwkZkPGxVai+geOnsClKKraQq7eI27tK4TC18LhIV/1oCvaNe3ScT9sqb4qfCyvUZmYwGWktEb5rLDwXE4P4SemnUjrtF2yZgueQ4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR11MB044526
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-15 at 11:12:55 +0100, Sebastian Brzezinka wrote:
> Replace  array element count with the ARRAY_SIZE() helper from
> igt_macros.h, and include that header where it was not yet included.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

Reviewed-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>

Thanks
Krzysztof
