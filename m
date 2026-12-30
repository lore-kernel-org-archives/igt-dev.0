Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917EF606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VYnwlROP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B60D10EBDA;
	Wed, 30 Dec 2026 10:09:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF25910E221
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798625288; x=1830161288;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=OXGkYwkPv0m5Ri/ZXQVvUci2/uUthxLCjC4LjZIVGxU=;
 b=VYnwlROPf/TL1g3JALjIsrGtf3ai5x1nw3c5JTi4dIS8Xd0c7tuIZPKM
 1v7Nh73nStgeVlwsyEaeGpz5o5m1htGltuGkX1tOKaP/KBs127RCBL3xf
 Z/LDvqUNyM2JIJWq5MTtz/q2O+90KysgwD9AWR438mqXF+N/WSUNe52FX
 HmJA3qnjJ3Jngr5097Aiq1VdHPqPtkfD8oBYQPRX89NqHZIphNMiprxC3
 URuIzRzpbA5ZoDFBTyZ2B7x3mvijMh4/lK0jXnsczcvqxT48qIqIjP9hA
 NgGAc5iDC+pErrCY3FNB53IXwjzMvlwkOaV6d4jEO+FbHGoasl5AJLrxg Q==;
X-CSE-ConnectionGUID: bFzRY+WrSQOe/WAL82YAHw==
X-CSE-MsgGUID: DCwFMfw8SEqyWQyy76RPGA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7512084"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7512084"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:08:08 -0800
X-CSE-ConnectionGUID: w6OWRi+2Rfebis3jGw66cQ==
X-CSE-MsgGUID: o/aEd7LhSZ2VMaBF8lXTsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20520527"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:08:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:08:07 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:08:07 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.8) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:08:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JSSBAiqWZp7/QbdPQiaNYF//a2cbwO+vvnXURUHva+AMFaYX5VIQ3LAxXlUj3BH5PlT5DJTVdVkAQTDTpscKF4Bx/2ruzXw+xmktccx2UjGzVzWLCIR0Pix8tWydXi6lzWHKsDd/WcC6pTUdc/DTnUBOSjUcGuHCjCs/UKxlmt6wCjzTZ5Oij7gS8xmkxZH8xMnMLByA5ADeV59tyVoY7s9JEL+WaJLuhBHXBv/m89MD9gH6ma9SrtBgridEv7WRsT6g5Pq1NbeTIWObljPrBa1UTOq2X3rU7B7D0yZ5cGyoytyAkoZywPIjwxSm3Tnpm6l+2OCkqVKBFgnB1idOog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OXGkYwkPv0m5Ri/ZXQVvUci2/uUthxLCjC4LjZIVGxU=;
 b=YCdM5E1Cq0HMVVsy93v7/0fDv2Pg65mpDzp5gTldcUuhg94CjreS71Eot7Idi3lVSQdK7rce6Pgs/ol/yfnZ7Ibiv9riA32ARltl+CS/vnw/MAHepJwibFT3lgybOr/k8cqgWcerVmwBnOcCK+vyApreRtxyylFUfKk2Hltku59JXniJUBMOsi1j7GOt1TUPHFQ55ZMfOW2FGn+quta3lyi3aoPvAzqgeJOHnqIF8FwMPkuMnvxhCRBaZZ1bsAPfcBh8yZrQQ3aBvpcxKW64zzlcgZS39/P910GVEWcaR418paO+vT2bm3YZ40JboroYsPHe8oss3ycZBxPekm4KLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ2PR11MB8403.namprd11.prod.outlook.com (2603:10b6:a03:53c::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 10:08:03 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 10:08:03 +0000
Date: Wed, 30 Dec 2026 11:07:59 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 5/9] tests/intel/xe_sriov_vgpu_profiles: Add
 invalid blobs and limits tests
Message-ID: <20261230100759.gra3gy7g3cmqpmjl@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-6-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229161920.209569-6-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TL2P290CA0021.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ2PR11MB8403:EE_
X-MS-Office365-Filtering-Correlation-Id: 78a72766-a3a3-4e13-0b63-08df665ccac6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261022113327099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261022075727099003|4143699003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 0GCE/lNWbL8FNfHEJGRIpKM7uQt3oJnzXgN8Cyka/gUyIBasm5jhrHN11ADoLJ3ZO+KUk4k7+HlfE7XnxVBldGDH6ZbC9KF1ahHOWNPKlN+GzQhP8AXj7LaEqUtLK2UiKKH/f9Kg4prt9Z51qodBlmXPo/T6xbuWCAo5Tf2fl6eRTaPchXKOh5sSGxUV7CN3L3/G3AH1qYtKQUG1KO2ya3U7ChoRJW9u0CMVk5ZTZFNi2fIe8uAcOx+rY+ACYw2Q8Kil9BogSUTy92DD4VoH/qzXriEn17PLLfPpOOPJKvTYZdQDDu2aqY3o/HB5Ovr6jWhyaVIlpAjpuqiTnuMaUGiIfWQ/STiAzTLoeTqqMIH+KMfPxh9t7AQKrBJpH/mgM2XLO6c9Sg5Ipy5JsHN6Xa9Xz1dM43XHiuzvHtdrcDclPBw7m/NeQTDGiLAwWiwqoD1CZir5PX6HwWV/pUvviKXhNAuKfkW5SZV5DJ0jTWnHOGs6OwM6YsmWzUH6/fnyZN4A3VuW6AlKhhX2EhnlS1TzVSOT68jP/tDAxvq5AURuXBfrhLW1zawb7hIUZ8u1nvToCrRlnSuuDx3OxWzDuT6pshlKW9N+M2qJ4HrVdCfaYnmegLm3bWT6h3AkC3+rKHoQZWlGtPyNLz/Ar8aUZ+XU1JJHSHsp4h8ZkxkkN3E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022113327099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022075727099003)(4143699003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z3dKd1piYWFqWk9LQUxhOVgxcDB0aXpaUXFCV1BvTktDblZpVWlDTVVuWTBy?=
 =?utf-8?B?b2I4V2d1T3dCOHV3U3NjQ3dwdzJjTUFLRDJMMlJZTHg2OERDSEpZdGd6d3hM?=
 =?utf-8?B?T3U5TjdJM3Z2emQ3cHpSU0piRUJ5R3pMQ2VpQU9yYmtJbzdOMkkwRHJra2x3?=
 =?utf-8?B?cVJDVGd1N1hFR2tkemNJcDZKd05hQTNEZlVUV1NFanV4U3Q3OW1NTjhXZ3Fw?=
 =?utf-8?B?OVNuTys5VUlGZWNna09FVlhYNWl4U0pRQlVGNy9Zd2lUL0dtTXl0UW5DelQy?=
 =?utf-8?B?RTJZMG9rbWxpY282WFRkV0w1cTBzenc5cHJaRXRseWpLRnVEV296QyticUVP?=
 =?utf-8?B?cnVNSGxVdU93SmptLzE3ajFoaGIxZHpLWDdtRm45NDRLVTFLMzltTWVyUjhF?=
 =?utf-8?B?TUM3eU05dlg2eDBtV0w2d1RWZERHd1BOR0ZvNkZyckJqRGpwY0tXRG5HUGhE?=
 =?utf-8?B?S2JJZ0FFSW5DVHJvUmpZeFNuRXFFb0tpd3Z4ZmlZK2d0MUc5TzRzaS9YS0tD?=
 =?utf-8?B?OGVuYmd3cndJYTJuMzd4Rm84K0RmcTI2cm5jMG1DWlY1eVRZOTRoaGxyYnpa?=
 =?utf-8?B?V1UzRXlPbFl1eGFWWTBzZ25Uem1QcGQzVkU2bk9rYjg4WTdYTVBxcjRLWjRR?=
 =?utf-8?B?Zk9PcUg0Nkk2bUNUOGNYcUNJQ2dvbzFTUlRhNEZRUGxVYlQ2M2hvOTNabHJw?=
 =?utf-8?B?bTV6enB4b0Z6Nm9XUlBxVmdIUTBlaGRrZFBPamJWNTZuOGVIcE5LTk9OTjBX?=
 =?utf-8?B?K0RUcG1qRWdVRmhwSnpoOU1MWUZPdWFsbk5pVk5hYWtweFNGMlBMZWsvZkVx?=
 =?utf-8?B?a1B4R3FBYzZZRy8rbHZidU5HZDlVaTFmc1pVN01XdjBLRUpZNGpqMEpBOTlk?=
 =?utf-8?B?ZmZJbmFhbDBEeUpoRDllWGRlQnNGbnhkVllIOVFBRFc4MkdPR21GRllDWDhB?=
 =?utf-8?B?WnpEVkFzNTJaZEM4SUpqUXMvUDB1NDlKbUlnSFdaa05EdHpGay9RYkRveFUx?=
 =?utf-8?B?b3FTU2RqL1B0R09xYkwvMkt3WE5ndVQrQ0ppdFovZFArZXYzcHFnQk42M044?=
 =?utf-8?B?VXdmVHZ6ZWY4b2NTMmlHUm9Cd3lJLzQ1Q0N6am9veHNpNGg1M1pxQjBZa0w0?=
 =?utf-8?B?Rng1OVh1QTIvVGtYUDdqOUx4bjhncEVldVJkcVFTbHNMcW1xdnpoUDljYkZC?=
 =?utf-8?B?S1FNNk5vNjNpM1BicnFNTUJEYktkQ1RRRkV4YXBYdjVqRzBlMHltVUE5TU9j?=
 =?utf-8?B?ZlpEYkNEVW9UL1NJSVZlUzhuK1pYWWdGYmZJUUZjVzh0MjVQL2pBUzhyWER5?=
 =?utf-8?B?SFFQc3hIR0JxeUh3VTVWeFUvQUdtRitlbkxvcnl3NUNnNzhCMjh3TGNJdjNE?=
 =?utf-8?B?bWhtRWdDZkd1SFlCb1dmcnp2LzJtY2JIWHRYYUJmVVl6RkJjNnhnVU5ZcjVG?=
 =?utf-8?B?Q3JTYWdjc3lNTkZlQjdaRngvRllpeloyZWc2U2UySXc3dTR6YjFXbHltby9O?=
 =?utf-8?B?QnJlRTR1aEJPY1M0dDNZRlF4Z1Y3dHMvQ3AzYjQ5RnJKdHB2ZlJseGZhTFNS?=
 =?utf-8?B?cGk3UWloY2lyejAzL1RpMStwYmJLVnpWWmYwMzZ0S2JsMnRXK0F2dkNsWWtv?=
 =?utf-8?B?Ty9SN3pmR2R5RUJSYnNYdmd3UldHc3hPVUQzTGNtTFVmajBLSkl0RGt6anNw?=
 =?utf-8?B?cVpuQjBkR1RDMXUwb1ZnN1pzcTBvVnhEbjdIZEtsQmNNOWovSHpFbzBCSi96?=
 =?utf-8?B?WkR4WEZFQ3llUGhaRzN6Z1NhTTJLY3gzMDlDQ3JyV0wxSnlBYm43MmRkcXJu?=
 =?utf-8?B?NzlXUWhITExPc0JCUW14WnlXWUxVRktqaHZNZENic0hQeTZHYWV2Z3ZLVU9P?=
 =?utf-8?B?N2w2SGlvNmxIMUs4K3VxaEdFaGYwZ3dRMk03R25SMzZjT2hvM0ZZU0dQRUhx?=
 =?utf-8?B?UGxjY3E4UWQzVnNHb04vV2Y2Qk84SkVXcGpaN2RoM01QTVcyU3hoY2xDdk1M?=
 =?utf-8?B?Z1FzVTB6akdzWlY2LzZlSzh3ZFZJNGNqSmhTa2E2a2JzazNrTU1Nb1YrWEx6?=
 =?utf-8?B?dVFJZnBBVDg0RzdZaEphM3RFMEVmalRKeVpoM2NQWW11OThrV09iVDlMZ1Nl?=
 =?utf-8?B?TG12OGZJdllZYWFFb1JKa2VqTlZmNG9ZWlViN0lGSG56bForZVEwdFN5anA5?=
 =?utf-8?B?NU1EcVFkVC9wUi9PbHBpMkZkTFZubjRweG1zMEg1cTY1WGp1MmlMNERHS1Zw?=
 =?utf-8?B?UXB6TWVucURUTWJ6NUVxeDJLcXpZbk1oNEREbnNhcU5ibWhNSngzbzZ2N0t1?=
 =?utf-8?B?V3BZTlI0SjE4SHpMMlIxOWhvREFxWFBkdnhLSDlzNGlyclBEYXV6YWloVzkz?=
 =?utf-8?Q?d8JSOi8mTEUZfZTc=3D?=
X-Exchange-RoutingPolicyChecked: aYB+iKl9LLwuFQQ2Y3Tc93bW+32Og8/BcVKpocH0DvaiW6kC8zXQQqy2q3ZK/23qcQMkO1rC3kTLgOAn55lpK8nXv3x6a4B9LgkYGBAmnrTwHpFc8LbcYn+/urpR6Maydrpqv7Q1JTKF211CPUjCtJQf0vp9EsFCvHn/O2jZK8nqPHMZHLgoKrVU9/WYkgh1g93tupZrsq5RB/nBb18DXHaNlyhHqaqd16SKcPPKkSjI0ady0toQAEsNU51JTXffuKryatPsIvFbDTw0leBI/czyKfDNsp7382+xpMEgYGnNQOZ1D7Xdlq9725/EYCs+gLnYuAKkab0FB8tnmyIuaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 78a72766-a3a3-4e13-0b63-08df665ccac6
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:08:03.6708 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HsvaPlqe/JYKIbccO/5fNx47jQa66k+DdCiaImoRDmBnw5Po2EsLW6hwvM2oTvRuT/6gICmOBJLKwfHFxON2FoyZaUgfAor8WyGKL6OBheM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8403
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:15 +0100]:
> Add negative tests for the VGPU profiles import, to verify that the
> driver rejects invalid blobs, and that the import is all or nothing:
> no profile from the rejected blob is imported and the already available
> profiles are kept, both when appending and when replacing.
> 
> The import-invalid-blob subtest is table driven and covers, among
> others, a missing or unsupported blob version, reserved or malformed
> profile names, every required KLV missing, out of range values,
> duplicated KLVs, invalid device IDs and descriptions, truncated, odd
> sized and oversized blobs, and a blob that goes over the size limit
> with the second write, after valid data was already written. The
> longest name and description that fit in the KLV are checked without
> the terminating NUL, to reach the validation that follows the KLV
> decoding. The cases that depend on the device having VRAM are not run
> on integrated devices.
> 
> Add also tests of the empty blobs and of the limit of the number of
> profiles that can be available at the same time.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
> v2:
>   - Use the omit mask; add missing-pf-exec-quantum,
>     missing-pf-preempt-timeout, missing-vf-preempt-timeout and
>     missing-vf-ggtt (Piotr)
>   - Make name-16-chars expect -ENOTNAM, add desc-too-long and desc-256-chars
>     (-EILSEQ) using blobs without NUL (Piotr)
>   - Add failed-second-write (Piotr)
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 345 +++++++++++++++++++++++++++
>  1 file changed, 345 insertions(+)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index d985fac48..4907fadc2 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -497,6 +497,331 @@ static void import_shared_file(int pf)
>  	assert_profiles(pf, names, ARRAY_SIZE(names));
>  }
>  
> +/**
> + * SUBTEST: import-empty-blobs
> + * Description: Verify behavior of empty blobs and blobs with only version
> + */
> +static void import_empty_blobs(int pf)
> +{
> +	const char * const keep[] = { KEEP_PROFILE };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +	import_simple(pf, false, keep, ARRAY_SIZE(keep));
> +
> +	/* nothing to append */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import(pf, NULL, 0, false), 0);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +
> +	/* only the version: no profiles, nothing to append */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), 0);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +
> +	/* but non-empty blob without applicable profile can't delete existing ones */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOENT);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +	xe_vgpu_blob_fini(&blob);
> +}
> +
> +/*
> + * Expected errno of the import, or ERR_ANY if it only has to fail. The exact error
> + * is checked where it has a well defined meaning, not for every validation done by
> + * the driver.
> + */
> +#define ERR_ANY		INT_MAX
> +
> +enum special_blob {
> +	SPECIAL_NONE,
> +	SPECIAL_NO_VERSION,
> +	SPECIAL_MAJOR_2,
> +	SPECIAL_DUP_PROFILE,
> +	SPECIAL_GOOD_THEN_BAD,
> +	SPECIAL_TRUNCATED,
> +	SPECIAL_ODD_SIZE,
> +	SPECIAL_OVERSIZE,
> +	SPECIAL_WRITE_ERROR,
> +};
> +
> +enum tweak {
> +	TWEAK_NONE,
> +	TWEAK_ZERO_VFS,
> +	TWEAK_TOO_MANY_VFS,
> +	TWEAK_ZERO_GGTT,
> +	TWEAK_ZERO_CTXS,
> +	TWEAK_ZERO_VRAM,
> +	TWEAK_VF_PRIO_HIGH,
> +	TWEAK_PF_PRIO_INVALID,
> +	TWEAK_DESC_NON_PRINTABLE,
> +	TWEAK_DESC_TOO_LONG,
> +};
> +
> +struct invalid_blob {
> +	const char *test;
> +	int err;
> +	const char *name;
> +	unsigned int flaws;
> +	unsigned int omit;
> +	enum tweak tweak;
> +	enum special_blob special;
> +	bool needs_vram;
> +};
> +
> +static const struct invalid_blob invalid_blobs[] = {
> +	{ "no-version",		-EPROTO,	"igt_bad", .special = SPECIAL_NO_VERSION },
> +	{ "unsupported-major",	-EPROTONOSUPPORT, "igt_bad", .special = SPECIAL_MAJOR_2 },
> +	{ "duplicated-profile",	-EEXIST,	"igt_bad", .special = SPECIAL_DUP_PROFILE },
> +	{ "valid-then-invalid",	ERR_ANY,	"igt_bad", .special = SPECIAL_GOOD_THEN_BAD },
> +	{ "truncated",		ERR_ANY,	"igt_bad", .special = SPECIAL_TRUNCATED },
> +	{ "odd-size",		-EINVAL,	"igt_bad", .special = SPECIAL_ODD_SIZE },
> +	{ "oversize",		-EFBIG,		"igt_bad", .special = SPECIAL_OVERSIZE },
> +	{ "failed-second-write", -EFBIG,	"igt_bad", .special = SPECIAL_WRITE_ERROR },
> +	{ "reserved-name-auto",	ERR_ANY,	XE_SRIOV_PF_MODE_AUTO },
> +	{ "reserved-name-custom", ERR_ANY,	XE_SRIOV_PF_MODE_CUSTOM },
> +	{ "reserved-name-profile", ERR_ANY,	"profile" },
> +	{ "name-with-space",	ERR_ANY,	"has space" },
> +	{ "name-with-dash",	ERR_ANY,	"a-b" },
> +	{ "name-not-ascii",	ERR_ANY,	"caf\xc3\xa9" },
> +	{ "name-empty",		ERR_ANY,	"" },
> +	/* 16 chars fit in 4 dwords only without the NUL, so the KLV is accepted */
> +	{ "name-16-chars",	-ENOTNAM,	"A234567890123456", XE_VGPU_FLAW_NAME_NO_NUL },
nit: please use .flaws = ... here and in the other entries, rather than mix
positional and designated initializers.
> +	/* with the NUL, the name takes more dwords than allowed */
> +	{ "name-too-long",	-ENAMETOOLONG,	"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" },
> +	{ "missing-name",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_NAME },
> +	{ "missing-devids",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_DEVIDS },
> +	{ "missing-num-vfs",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_NUM_VFS },
> +	{ "missing-pf-config",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_PF_CONFIG },
> +	{ "missing-vf-config",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_CONFIG },
> +	{ "missing-pf-exec-quantum", -ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_PF_EQ },
> +	{ "missing-pf-preempt-timeout", -ENOKEY, "igt_bad", .omit = XE_VGPU_OMIT_PF_PT },
> +	{ "missing-vf-exec-quantum", -ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_EQ },
> +	{ "missing-vf-preempt-timeout", -ENOKEY, "igt_bad", .omit = XE_VGPU_OMIT_VF_PT },
> +	{ "missing-vf-ggtt",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_GGTT },
> +	{ "missing-vf-contexts", -ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_CTXS },
> +	{ "missing-vf-vram",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_VRAM,
> +	  .needs_vram = true },
> +	{ "zero-num-vfs",	-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_VFS },
> +	{ "too-many-vfs",	-ERANGE,	"igt_bad", .tweak = TWEAK_TOO_MANY_VFS },
> +	{ "zero-ggtt",		-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_GGTT },
> +	{ "zero-contexts",	-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_CTXS },
> +	{ "zero-vram",		-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_VRAM,
> +	  .needs_vram = true },
> +	{ "vf-priority-high",	-ERANGE,	"igt_bad", .tweak = TWEAK_VF_PRIO_HIGH },
> +	{ "pf-priority-invalid", -ERANGE,	"igt_bad", .tweak = TWEAK_PF_PRIO_INVALID },
> +	{ "duplicated-name-klv", ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DUP_NAME },
> +	{ "duplicated-vf-klv",	ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DUP_VF_EQ },
> +	{ "devid-reserved-bits", ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DEVID_MBZ },
> +	{ "desc-non-printable",	ERR_ANY,	"igt_bad", .tweak = TWEAK_DESC_NON_PRINTABLE },
> +	/* 255 chars and the NUL fit in 64 dwords, 256 chars need one more */
> +	{ "desc-too-long",	-E2BIG,		"igt_bad", .tweak = TWEAK_DESC_TOO_LONG },
> +	/* without the NUL 256 chars fit in 64 dwords, but are too long for the driver */
> +	{ "desc-256-chars",	-EILSEQ,	"igt_bad", XE_VGPU_FLAW_DESC_NO_NUL,
> +	  .tweak = TWEAK_DESC_TOO_LONG },
> +};
> +

Not necessarily in this series, but some driver checks are not covered yet:
- num_vfs over U16_MAX (-EOVERFLOW), too-many-vfs uses exactly U16_MAX,
- DEVIDS with 0 (-ENODATA) or more than 64 entries (-E2BIG), which can be
  built with xe_vgpu_blob_add_klv(),
- u32/u64 KLVs with wrong length (-ENODATA/-ENOMSG),
- a blob with a second section of unsupported major version.

Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>



> +static void apply_tweak(struct xe_vgpu_profile_def *def, enum tweak tweak)
> +{
> +	static char long_desc[XE_VGPU_KLV_DESC_MAX_CHARS + 2];
> +
> +	switch (tweak) {
> +	case TWEAK_NONE:
> +		break;
> +	case TWEAK_ZERO_VFS:
> +		def->num_vfs = 0;
> +		break;
> +	case TWEAK_TOO_MANY_VFS:
> +		/* more than any device can support, not just more than max_vfs */
> +		def->num_vfs = UINT16_MAX;
> +		break;
> +	case TWEAK_ZERO_GGTT:
> +		def->vf.ggtt_size = 0;
> +		break;
> +	case TWEAK_ZERO_CTXS:
> +		def->vf.num_ctxs = 0;
> +		break;
> +	case TWEAK_ZERO_VRAM:
> +		def->vf.vram_size = 0;
> +		break;
> +	case TWEAK_VF_PRIO_HIGH:
> +		def->vf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH;
> +		break;
> +	case TWEAK_PF_PRIO_INVALID:
> +		def->pf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH + 1;
> +		break;
> +	case TWEAK_DESC_NON_PRINTABLE:
> +		def->desc = "bad\x01 description";
> +		break;
> +	case TWEAK_DESC_TOO_LONG:
> +		memset(long_desc, 'd', sizeof(long_desc) - 1);
> +		def->desc = long_desc;
> +		break;
> +	}
> +}
> +
> +static void build_invalid_blob(struct xe_vgpu_blob *blob, const struct invalid_blob *c)
> +{
> +	const uint8_t major = c->special == SPECIAL_MAJOR_2 ? 2 : XE_VGPU_BLOB_VERSION_MAJOR;
> +	struct xe_vgpu_profile_def def;
> +
> +	init_def(&def, c->name, 1);
> +	def.omit = c->omit;
> +	apply_tweak(&def, c->tweak);
> +
> +	xe_vgpu_blob_init(blob);
> +	if (c->special != SPECIAL_NO_VERSION)
> +		xe_vgpu_blob_add_version(blob, major, XE_VGPU_BLOB_VERSION_MINOR);
> +
> +	switch (c->special) {
> +	case SPECIAL_GOOD_THEN_BAD:
> +		/* the second profile is invalid: reserved name */
> +		add_simple_profile(blob, "igt_good", 1);
> +		def.name = XE_SRIOV_PF_MODE_AUTO;
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		break;
> +	case SPECIAL_DUP_PROFILE:
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		break;
> +	case SPECIAL_TRUNCATED:
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		blob->len -= 2;
> +		break;
> +	case SPECIAL_OVERSIZE: {
> +		uint32_t zero[256] = {};
> +
> +		while (xe_vgpu_blob_size(blob) <= XE_VGPU_BLOB_MAX_SIZE)
> +			xe_vgpu_blob_add_dwords(blob, zero, ARRAY_SIZE(zero));
> +		break;
> +	}
> +	default:
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		break;
> +	}
> +}
> +
> +/*
> + * The valid blob is written first, but the next write fails, so the driver is
> + * expected to import nothing and report the error also when the file is closed.
> + */
> +static int import_with_failed_write(int pf, const struct invalid_blob *c, bool replace)
> +{
> +	static const uint32_t zero[256];
> +	struct xe_vgpu_blob blob;
> +	int fd, ret, err;
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, "igt_good", 1);
> +
> +	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, replace);
> +	igt_assert_fd(fd);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_write(fd, blob.dw,
> +							       xe_vgpu_blob_size(&blob)), 0);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	/* the blob is limited, and this is the write that goes over the limit */
> +	ret = 0;
> +	for (size_t size = 0; !ret && size <= XE_VGPU_BLOB_MAX_SIZE; size += sizeof(zero))
> +		ret = __xe_sriov_pf_vgpu_profiles_import_write(fd, zero, sizeof(zero));
> +	err = __xe_sriov_pf_vgpu_profiles_import_close(fd);
> +
> +	igt_assert_eq(ret, c->err);
> +	return err;
> +}
> +
> +static int import_invalid(int pf, const struct invalid_blob *c, bool replace)
> +{
> +	struct xe_vgpu_blob blob;
> +	size_t size;
> +	int ret;
> +
> +	if (c->special == SPECIAL_WRITE_ERROR)
> +		return import_with_failed_write(pf, c, replace);
> +
> +	build_invalid_blob(&blob, c);
> +	size = xe_vgpu_blob_size(&blob);
> +	/* not a multiple of dword */
> +	if (c->special == SPECIAL_ODD_SIZE)
> +		size -= 2;
> +	ret = __xe_sriov_pf_vgpu_profiles_import(pf, blob.dw, size, replace);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	return ret;
> +}
> +
> +/**
> + * SUBTEST: import-invalid-blob
> + * Description: Verify that malformed or invalid blobs are rejected with
> + *		expected error and without any change to available VGPU profiles
> + */
> +static void import_invalid_blob(int pf, const struct invalid_blob *c)
> +{
> +	const char * const keep[] = { KEEP_PROFILE };
> +
> +	for (int replace = 0; replace <= 1; replace++) {
> +		int ret;
> +
> +		reset_state(pf);
> +		import_simple(pf, false, keep, ARRAY_SIZE(keep));
> +
> +		ret = import_invalid(pf, c, replace);
> +		igt_debug("%s: %s -> %d (%s)\n", c->test, replace ? "replace" : "append", ret,
> +			  ret ? strerror(abs(ret)) : "success");
> +		if (c->err == ERR_ANY)
> +			igt_assert_f(ret < 0, "import unexpectedly succeeded\n");
> +		else
> +			igt_assert_eq(ret, c->err);
> +
> +		/* all or nothing */
> +		assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +	}
> +}
> +
> +/**
> + * SUBTEST: import-profiles-limit
> + * Description: Verify that the number of VGPU profiles is limited
> + */
> +static void import_profiles_limit(int pf)
> +{
> +	struct xe_vgpu_blob blob;
> +	char names[XE_VGPU_PROFILES_MAX + 1][16];
> +	const char *ptrs[XE_VGPU_PROFILES_MAX + 1];
> +
> +	for (unsigned int i = 0; i <= XE_VGPU_PROFILES_MAX; i++) {
> +		snprintf(names[i], sizeof(names[i]), "igt_p%u", i);
> +		ptrs[i] = names[i];
> +	}
> +
> +	reset_state(pf);
> +
> +	/* the maximum number in the single blob */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i < XE_VGPU_PROFILES_MAX; i++)
> +		add_simple_profile(&blob, names[i], 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
> +
> +	/* one more, appended */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, names[XE_VGPU_PROFILES_MAX], 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), -ENOSPC);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
> +
> +	/* too many in the single blob, replacing */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i <= XE_VGPU_PROFILES_MAX; i++)
> +		add_simple_profile(&blob, names[i], 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOSPC);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
> +}
> +
>  int igt_main()
>  {
>  	struct igt_sysfs_choice choice;
> @@ -576,6 +901,26 @@ int igt_main()
>  	igt_subtest("import-shared-file")
>  		import_shared_file(pf);
>  
> +	igt_describe("Verify behavior of empty blobs and blobs with only version");
> +	igt_subtest("import-empty-blobs")
> +		import_empty_blobs(pf);
> +
> +	igt_describe("Verify that malformed or invalid blobs are rejected with expected error and "
> +		     "without any change to available VGPU profiles");
> +	igt_subtest_with_dynamic("import-invalid-blob") {
> +		for (unsigned int i = 0; i < ARRAY_SIZE(invalid_blobs); i++) {
> +			if (invalid_blobs[i].needs_vram && !xe_has_vram(pf))
> +				continue;
> +
> +			igt_dynamic(invalid_blobs[i].test)
> +				import_invalid_blob(pf, &invalid_blobs[i]);
> +		}
> +	}
> +
> +	igt_describe("Verify that the number of VGPU profiles is limited");
> +	igt_subtest("import-profiles-limit")
> +		import_profiles_limit(pf);
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
