Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E093606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azcelxfS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E036910E190;
	Wed, 30 Dec 2026 10:06:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29EB610E190
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798625109; x=1830161109;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=te5Qc7QYMPDk5QkCXyPIQVft5WUDd60ik4sNG+0AwjY=;
 b=azcelxfSMrmO28Ld9R3v+W4Dz9uJqHr4hRZAGHg0zdqD/AYg0QWlHnei
 TgGtt/9Y2qAdxalI6C8Y0AybccdXLCklQiaVdAOvlLFpBTqBGpTzggKEy
 jswcc0n4p+Vlk1UOTet/PNCvQXcQn8VKoLDh0cLnvLzWCFlE3MgaLZltu
 hYBEgsal9+eDLEg5lIR9ZTYwUB9HJCHb22GBXWV/z3ZpUhdB22UMlALMC
 A3RL+XWxVgCt9NtR9afnl+E9PjN/5fl35+9EkDeyybt72MVzrVTwRELEI
 gKI/AQRdmdhxAYw1m0UL3AMx6y2xIjenfnf+FA22/LnFcRhHoz6ffKx5r g==;
X-CSE-ConnectionGUID: nvgwCqfCTMGzphkm5kBQZA==
X-CSE-MsgGUID: HmORhPbWTNC+axCSIj01ow==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7511913"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7511913"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:05:09 -0800
X-CSE-ConnectionGUID: Sfl6K5A6QQO2dkvCzQig4w==
X-CSE-MsgGUID: Kc83CW7HSruUNreIvqNfiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20519828"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:05:09 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:05:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:05:08 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.59) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:05:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZSALso4lvWRd4dC0tPlIKB8tUiljPGto6GTE7zK3k2qSSJ2oUx7JaNcmuYhXlebRzFcD9aeuXtckBSgp2kh7dN5Fxj3gJ20B7MyoZEWgaJl/A4214It7Zplw5YOXGU/1xdFbSei7+C0jh8rDou74fr4EC/IUekH0PuMudcODGRAwwUmuueN2gOEdqTkQrhistPXRzH9sIfO1Gz15konYPiSnvxsoNVRWS8+hDnBjAukaZr+yRlL0SqQu9nsFDBvmMQ/He021KQVjVYxRt3ziSz2wbuvhMgJzMvJ99h4KSHOH9mdsgyGfLHF003gNk0pVFV76qI6fHtvstnL+nOlB0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=te5Qc7QYMPDk5QkCXyPIQVft5WUDd60ik4sNG+0AwjY=;
 b=gSBsXAv8H8ooeXrNY5dVbUu/WYPaXC8VJwt1bPjH+4WN2SOZ6t3D0GtU1yIZ1a97AJSMoGoi+qAJpG+73iBLzxLAMaNKS2yRUauK8eeC7F5p3H9tNzwvVzY9Ib9qomnrpgYhfTYOiNdGwJU5DrMCWFoKim2jb2ANb+Nmk0JHn0ms4aRd484/w2tp2+qPGmSKuG+qsbAeRp1PjYmU7TunO1UfbklPhdeE1D9Xa8sdDCQloSiIbmDCVUJfHUyM8ihJlqnkX05A5L4MHt290KdX08hF8xQjbtm/zrIF3dBLxzExy2pmjb8gJgXf4dTfdSQqQGaBy8mK4Qr3KPyzuOXa6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH3PR11MB8140.namprd11.prod.outlook.com (2603:10b6:610:15b::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 10:05:03 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 10:05:03 +0000
Date: Wed, 30 Dec 2026 11:04:57 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 4/9] tests/intel/xe_sriov_vgpu_profiles: Add
 VGPU profiles import tests
Message-ID: <20261230100457.wn2q6ylnrmse6y6c@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-5-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229161920.209569-5-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TLZP290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH3PR11MB8140:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d231b58-da0b-4acc-3b85-08df665c5f04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261022115727099003|261022113327099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261021130227099003|261102123227099003|261009221227099003|261009221727099003|261009223027099003|261009220027099003|261009223327099003|4143699003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: /YaxGDM6rBREeeXoYxFTCtNp8SPYX42TtRkcd8m0CORmWUpZtxiCVin5Pt3Z1XN1+V+JWRf71wwCIVWWO8/Tv/GNOHGp4YKIw2x26FcBrXWbjsk5IrkCDuwQOAZ1/5Ekm75GJdtOQqU4hU4/KzpF8JKBr6J26IflzAB5zOXhjZiU4Kx8pktWEEYUjh+pfMZgh5bstJqJftPmGzVHDBYVyhiwN9GqTDWHDaniy05f94qlNmiXqiz1i+bJTJu8u8ElFj5dM3BHY8qgbLlmnxhMtCiFebmjh5CjSEvB1Yh5wlgbs4U9/xeQDdGoZnTA4Ky3txETMvPu9C4RVEK4ROV5S3+SL/kB6g+wmLfavk+puwlWc7O1vPnzyeuOlSFaY5m3Mgc/uZj40tDKQ+E6ejMPFVDiq4P8Z4DYQ2/womrJj68Mwtk6YQVgUyiUHlDtD6hcgJKoHZedalZkMUChGGpWbY5F9mEVSbbJZ7lIVAyw4VT+y908Mpt1dnmKZn5+vn4AMC2qOuLqrABzSZ3GswkmAo96SEktnbamPGVVlNXjoc+8zJ/Xh0GtDzoxFXMntPBBBypHfnjQzFl9omPhEHNsUFBvUJIQsqNGAjcU5vm1yjiKD5VQFW6CzWYiuasL1o1pLLo493e6dL71RenJIoM+vMbpQ3trB7AHWA6DVztMors=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022115727099003)(261022113327099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261021130227099003)(261102123227099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009223327099003)(4143699003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UGxISW9uK3Jhd0Z3VDIwR3FpMFVJN3ZERERzRVdzS0RDSk5WaUIxOTZaWUp6?=
 =?utf-8?B?YlM5SFlabitPTzZFNWluanVXMXA2aUswT3A1NDBGUlJ5TVRLVjdlNzBHMCtZ?=
 =?utf-8?B?OE1DTERhcVZReW9rUzNrVTE1K1hsOGRwQlJhSUFwbzk5QzkweG1Bcjg0S1cr?=
 =?utf-8?B?SzJWaFo5dWg3OFZqaXUrNVJRTjVLRTRDTDRWMDFvdzRKREZWTDcybVBFR3BV?=
 =?utf-8?B?eWdqOHFsdlVXVGRRSlVDaFlrTU1ZQUNLcDNkRDM0VlhhNDMwYmZhbFoyUGIr?=
 =?utf-8?B?YXg4YWNEWXh5VmpnWllqVWlVQzdmZDNUTnN5Ulp5OGxpVlFVZmNSNjlRWG8x?=
 =?utf-8?B?WVJodGFtNDk0anNYY0tRMWhKRENNZEFLSEx2bkwrSDExMEtpb1hKSWgrSmI4?=
 =?utf-8?B?VHg1UFlFR0tXbjJ0WTAwN2tRVmUvVk54SXBDQUhYVnJDKzl2U2xlV1ZDa0g1?=
 =?utf-8?B?VDhVeHJYcWNQMjlsbWU1ZGRvQ0E2R240UHUyNlBHc2dpUXVncnFMd252cE1y?=
 =?utf-8?B?U1dBRy9yZFo0UjdkUHJqeTlBMFhnK1pDSmhOMW1hK3hkOG1pbkJPdERhbnNN?=
 =?utf-8?B?amRGdWpPWDZlcmgrUyttWk1iTkxQN29zN2ZDend6QjRtaEJ1L2ppbEgxNXZp?=
 =?utf-8?B?Q1RJMERCdXBiVERINzVIc1ErMTFsQlVGZWEvRE05MS9yV1BkSHB6UG4xWGQy?=
 =?utf-8?B?b0lOb2ZRdCtEQVM1ZERWelhENVBEN0NtOWlxbVQ3eERPZnBsZkVJKy8wc2FX?=
 =?utf-8?B?WVFwdS9MajJIUkhHam9VMzUycS9XS2lBYTFZZlVWSk1NSk5MQXd4Rm1tWXJF?=
 =?utf-8?B?bzlNOEo2eGhnditrWFUrdGRZeXg1UHNjTDluRUR0M0RlNmlrUzdhRGZSMnVt?=
 =?utf-8?B?aURpeDNwTzlFUGhFcmlSMnA2dVdkcHh1dXRaTm81bDRQdm1xQVIwWXRQeWFq?=
 =?utf-8?B?aHdidkpCaU1kdG1SNlRsUnk1MndWKzh3Q2c1RVZRNGhySFlma1hvOGV6MVdM?=
 =?utf-8?B?MlNTL3NMRloxVFZzOXc2QVlkamtnYWgxcEQrelVxZElpTENkeUpoZzhOSWxU?=
 =?utf-8?B?U1c2WGIrdlRoa1V3blc3ak1HTVFkUnQ2azVHK0wwNGZNNkc5QXJWTG1jY1dh?=
 =?utf-8?B?OVpKOC9aTldSTmo5cFpBN2NRRWZ6OEo3ZjBuTGt0NlFlYkpFSjFEU0MxUnVv?=
 =?utf-8?B?NFdxYk4zNVlQSHhVWmxCM0RyQklHdVlwalpjbUk1cmRReFBxeEZEaklVc0RL?=
 =?utf-8?B?ZGpYbE1jT3AyVHZsSEt3Yi9RSkJPSDladFYrVTJaMlk0dTVQcStiSTlEcEE3?=
 =?utf-8?B?UEt4Y3BPbjZUUnk0bzY1dXJmTWRZQzVacWpHL3I5UEluZGMyZkFEQXFqb3No?=
 =?utf-8?B?MWhGMHJURXRmY1NHYU4xNGx6YkwxRmxtbXVpWGV3WVFaKzkxRDRuZlpVUEN5?=
 =?utf-8?B?ZFM2K0NmeXg4WFBzakNQaGJNOTFONm9UbTVic1hsNnJGZnE1M1AxOS9OVXdH?=
 =?utf-8?B?ZWphMUs1VFVlVlFvMHQyVHo2SGliTHFyUCtZM2RxNkM0VGYxQmNFaGxhSUNv?=
 =?utf-8?B?WGd2TGphUmdZcEVQdm92em5GNzlmR1QxUEY0MWMzWUNGU2tYTzZUYS9EUFVI?=
 =?utf-8?B?b0J4UUFQMkJGU3VycXowTHNicVUvU0JCZDQ0dW04SmpTbXBYZWNBR043VHAv?=
 =?utf-8?B?b1RHaXZ2U1REOVJLd0lRN3dJZzZFa3pESlZXdzlFUkkvWXlqY01IOWZEUXBZ?=
 =?utf-8?B?NlhXaEd0UHJyNlhvNzQ1dGwzMUxtRW8vcTdyYTBzYk9jOVI2MnhkZ2JiNEdH?=
 =?utf-8?B?dC9wa1Y2bEV5V1cvRjdLTlE1aVFYYmwrSG0ycHpUbEZWcWtQeVRWNzNpUjRm?=
 =?utf-8?B?YUdhbjN1Y0NsZnhEU0NseDlwY3pyeWtmdHdvd3NjUXBWRTRCNUFXdTNmc2RH?=
 =?utf-8?B?QXp6eE14bk05ek9RVS9xRUdIWnd0ZXhwY2M5aDJrSEo5TWN3ODEwUytDcFFz?=
 =?utf-8?B?T3RMVU1qSmJUekJZYXRGck5RZXhDV3BkTzR6cFFPa2x5enIxbUJ1RFR5MWs0?=
 =?utf-8?B?eWFFTXNGL0VZc1QxVm1pTGVsVHl4RUNCa251VVV3dWJMajN4eGdGcGNtRzlQ?=
 =?utf-8?B?SFRUMGd0M0xKWFZ1UUhFRlVQOWNMUTF4ZUMwblhBMGU5VC9vTE9DWEJPV1V3?=
 =?utf-8?B?cE53MnZjL3dUbFJGZ2l5bENKY0t2V2JJb2RvTHB2d2p6cWxHKzkvWUdGMGhp?=
 =?utf-8?B?YWZvRjBlYU9XOGRVVm1BT3VOSWlBMnMzekR6WlIwNURCMmVYNTFjUlZiVWw2?=
 =?utf-8?B?UWdUc3pSVUhaRGxGTTljcWlkRkxJcmdzTHdGMUFaakpqVGJ1MVd6UVBzT2lL?=
 =?utf-8?Q?QisD7NxqQAwXr2pI=3D?=
X-Exchange-RoutingPolicyChecked: C9BR51lvdzB1dxQmjH0dfF0T7VNoqm069fjOmMuaD3INN9VVB8+ijM9eNhzum8zoEpQzD4oGoltlw5/6UdunfXhS/4ZpucsvCZlx3ugpllZondsSdg9VFu5ZbqrHxDHesNAWNubYhO+sdul6tAXNJoMDn+3lDvvoIU83eR09ju77yKyNK+gf26dTDxdintFa2bBWEoh/IvCtoQH/U9GLA0DIA2Q4RbyKH/mVBzy6u2NJMVFpQx8tZ6z8uCWz8KjE+gufCsDC8++iMGCpQGgQs7tOGDcoXESwL6pKm7guGkynbimmeBJsTGPuldgugl0pOoop8We9oVGS5YPv2nGgJw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d231b58-da0b-4acc-3b85-08df665c5f04
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:05:02.9669 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9dBapqGbDhlk20pUFLipTR8Z1tDwURdt9RTJNueZoj9CX5nEsZQbyqs6+Gq8zbVSPWGbCBeDl/j54a5Hr8XIHJnPvwQnroOnvMkbQ0oO4ak=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8140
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

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:14 +0100]:
> Add a new test for the Xe PF VGPU profiles, starting with the import of
> valid profiles using the profiles_import debugfs attribute.
> 
> The tests build the blobs using the xe_sriov_vgpu_blob helpers and check
> the result using the profiles_info and provisioning_mode attributes:
> 
>  - import-basic: valid profiles are imported and listed
>  - import-append: profiles are appended, duplicates are rejected
>  - import-replace: profiles can replace the available ones
>  - import-delete-all: profiles can be deleted, using an empty file or
>    a single newline, as written by echo
>  - import-other-device-skipped: profiles for other devices are skipped
>    and can't replace profiles of this device
>  - import-multiple-sections: concatenated blobs with different minor
>    versions
>  - import-unknown-klv-ignored: unknown KLVs are ignored
>  - import-multiple-writes: a blob written in many steps is imported
>    as a whole, when the file is closed
>  - import-shared-file: if the open file is shared by many descriptors,
>    the profiles are imported when the last one is closed
>  - import-multiple-devids, import-optional-fields (with all KLVs that
>    the driver doesn't require omitted) and import-max-name-length:
>    corner cases of the profile definition
> 
> The tests replace and delete VGPU profiles, so they are skipped if any
> profile is already available on the device, or if the custom
> provisioning mode is active, as it would be lost. VFs drivers autoprobe
> is disabled for the test duration.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
> v2:
>   - Require the auto provisioning mode in the fixture, drop the redundant
>     restore_auto_provisioning call (Piotr)
>   - Make import-optional-fields omit all optional KLVs and check zero values
>     (Piotr)
>   - Add import-multiple-writes and import-shared-file (Piotr)
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 586 +++++++++++++++++++++++++++
>  tests/meson.build                    |   1 +
>  2 files changed, 587 insertions(+)
>  create mode 100644 tests/intel/xe_sriov_vgpu_profiles.c
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> new file mode 100644
> index 000000000..d985fac48
> --- /dev/null
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -0,0 +1,586 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <stdio.h>
> +#include <string.h>
> +
> +#include "igt.h"
> +#include "igt_debugfs.h"
> +#include "igt_sriov_device.h"
> +#include "igt_sysfs.h"
> +#include "igt_sysfs_choice.h"
> +#include "intel_chipset.h"
> +#include "xe/xe_query.h"
> +#include "xe/xe_sriov_admin.h"
> +#include "xe/xe_sriov_debugfs.h"
> +#include "xe/xe_sriov_provisioning.h"
> +#include "xe/xe_sriov_vgpu_blob.h"
> +#include "xe/xe_sriov_vgpu_profiles.h"
> +
> +/**
> + * TEST: xe_sriov_vgpu_profiles
> + * Category: Core
> + * Mega feature: SR-IOV
> + * Sub-category: provisioning
> + * Functionality: VGPU profiles
> + * Description: Examine behavior of the SR-IOV VGPU profiles imported by the PF
> + *		driver using a binary blob and used to provision VFs.
> + *		Note that these tests are skipped if any VGPU profile is already
> + *		available on the tested device, as they would delete it, or if
> + *		the custom provisioning mode is active, as they would reset it.
> + * Run type: FULL
> + */
> +
> +IGT_TEST_DESCRIPTION("Xe tests for SR-IOV VGPU profiles");
> +
> +#define PROFILE_1VF	"igt_vgpu_1"
> +#define PROFILE_MULTI	"igt_vgpu_multi"
> +#define KEEP_PROFILE	"igt_vgpu_keep"
> +
> +static uint16_t pf_devid;
> +static const uint16_t other_devids[] = { 0x1234, 0x5678 };
> +
> +static void init_def(struct xe_vgpu_profile_def *def, const char *name, uint32_t num_vfs)
> +{
> +	*def = (struct xe_vgpu_profile_def) {
> +		.name = name,
> +		.desc = "IGT test profile",
> +		.devids = &pf_devid,
> +		.num_devids = 1,
> +		.num_vfs = num_vfs,
> +		.vf = {
> +			.eq = 20,
> +			.pt = 20000,
> +			.ggtt_size = SZ_64M,
> +			.vram_size = SZ_256M,
> +			.num_ctxs = 256,
> +			.num_dbs = 8,
> +		},
> +	};
> +}
> +
> +static void add_simple_profile(struct xe_vgpu_blob *blob, const char *name, uint32_t num_vfs)
> +{
> +	struct xe_vgpu_profile_def def;
> +
> +	init_def(&def, name, num_vfs);
> +	xe_vgpu_blob_add_profile(blob, &def);
> +}
> +
> +static void import_simple(int pf, bool replace, const char * const *names, unsigned int n)
> +{
> +	struct xe_vgpu_blob blob;
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i < n; i++)
> +		add_simple_profile(&blob, names[i], 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, replace);
> +	xe_vgpu_blob_fini(&blob);
> +}
> +
> +/* verify the available profiles are exactly @names, in the same order */
> +static void assert_profiles(int pf, const char * const *names, unsigned int n)
> +{
> +	struct igt_sysfs_choice choice;
> +
> +	igt_assert_eq(xe_sriov_pf_vgpu_profiles_count(pf), n);
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, &choice), 0);
> +	igt_assert_eq(choice.num_tokens, n + 2);
> +	igt_assert_f(!strcmp(choice.tokens[0], XE_SRIOV_PF_MODE_AUTO),
> +		     "'%s'\n", choice.tokens[0]);
> +	igt_assert_f(!strcmp(choice.tokens[1], XE_SRIOV_PF_MODE_CUSTOM),
> +		     "'%s'\n", choice.tokens[1]);
> +	for (unsigned int i = 0; i < n; i++)
> +		igt_assert_f(!strcmp(choice.tokens[i + 2], names[i]),
> +			     "profile #%u is '%s', expected '%s'\n",
> +			     i, choice.tokens[i + 2], names[i]);
> +}
> +
> +static void assert_mode(int pf, const char *expected)
> +{
> +	struct igt_sysfs_choice choice;
> +	const char *active = xe_sriov_pf_provisioning_mode_active(pf, &choice);
> +
> +	igt_assert_f(!strcmp(active, expected), "active mode '%s', expected '%s'\n",
> +		     active, expected);
> +}
> +
> +static void restore_defaults(int pf)
> +{
> +	igt_sriov_disable_vfs(pf);
> +	/* VFs are gone, so this can't fail, but the mode may be already auto */
> +	__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
> +	__xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +}
> +
> +static void exit_cleanup(int pf, int sig, void *data)
> +{
> +	/* VFs are already disabled by the SR-IOV exit handler */
> +	__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
> +	__xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +}
> +
> +static void reset_state(int pf)
> +{
> +	restore_defaults(pf);
> +	assert_profiles(pf, NULL, 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +}
> +
> +/**
> + * SUBTEST: import-basic
> + * Description: Verify that valid VGPU profiles can be imported and are listed
> + */
> +static void import_basic(int pf)
> +{
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
> +	/* don't assume more than 1 VF is available, limited by platform or max_vfs */
> +	uint32_t vfs_2nd = min(2u, igt_sriov_get_total_vfs(pf));
> +	struct xe_vgpu_blob blob;
> +	char devid[16], vfs[32];
> +	char *info;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, PROFILE_1VF, 1);
> +	add_simple_profile(&blob, PROFILE_MULTI, vfs_2nd);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	info = xe_sriov_pf_vgpu_profiles_info(pf);
> +	igt_debug("%s\n", info);
> +	snprintf(devid, sizeof(devid), "%#06x", pf_devid);
> +	igt_assert(strstr(info, "Name: " PROFILE_1VF));
> +	igt_assert(strstr(info, "Name: " PROFILE_MULTI));
> +	snprintf(vfs, sizeof(vfs), "Number of VFs: %u", vfs_2nd);
> +	igt_assert_f(strstr(info, vfs), "'%s' not found\n", vfs);
> +	igt_assert(strstr(info, "Description: IGT test profile"));
> +	igt_assert_f(strstr(info, devid), "device id %s not found\n", devid);
> +	free(info);
> +}
> +
> +/**
> + * SUBTEST: import-append
> + * Description: Verify that imported VGPU profiles are appended to the already
> + *		available ones, and that duplicated names are rejected
> + */
> +static void import_append(int pf)
> +{
> +	const char * const first[] = { PROFILE_1VF };
> +	const char * const both[] = { PROFILE_1VF, PROFILE_MULTI };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	import_simple(pf, false, first, ARRAY_SIZE(first));
> +	assert_profiles(pf, first, ARRAY_SIZE(first));
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, PROFILE_MULTI, 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, both, ARRAY_SIZE(both));
> +
> +	/* duplicated name: whole blob rejected, nothing changes */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, "igt_new", 1);
> +	add_simple_profile(&blob, PROFILE_1VF, 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), -EEXIST);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, both, ARRAY_SIZE(both));
> +}
> +
> +/**
> + * SUBTEST: import-replace
> + * Description: Verify that imported VGPU profiles can replace all available ones
> + */
> +static void import_replace(int pf)
> +{
> +	const char * const old[] = { PROFILE_1VF, PROFILE_MULTI };
> +	const char * const new[] = { "igt_new_a", "igt_new_b", PROFILE_1VF };
> +
> +	reset_state(pf);
> +
> +	import_simple(pf, false, old, ARRAY_SIZE(old));
> +	assert_profiles(pf, old, ARRAY_SIZE(old));
> +
> +	/* the same name as already available is fine when replacing */
> +	import_simple(pf, true, new, ARRAY_SIZE(new));
> +	assert_profiles(pf, new, ARRAY_SIZE(new));
> +}
> +
> +/**
> + * SUBTEST: import-delete-all
> + * Description: Verify that all VGPU profiles can be deleted
> + */
> +static void import_delete_all(int pf)
> +{
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
> +
> +	reset_state(pf);
> +
> +	/* nothing to delete */
> +	xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	assert_profiles(pf, NULL, 0);
> +
> +	import_simple(pf, false, names, ARRAY_SIZE(names));
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	assert_profiles(pf, NULL, 0);
> +
> +	/* a single newline works too, as it is what 'echo > file' writes */
> +	import_simple(pf, false, names, ARRAY_SIZE(names));
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import(pf, "\n", 1, true), 0);
> +	assert_profiles(pf, NULL, 0);
> +}
> +
> +/**
> + * SUBTEST: import-other-device-skipped
> + * Description: Verify that VGPU profiles for other devices are skipped, and
> + *		that they can't replace profiles of this device
> + */
> +static void import_other_device_skipped(int pf)
> +{
> +	const char * const keep[] = { KEEP_PROFILE };
> +	const char * const mixed[] = { KEEP_PROFILE, "igt_ours" };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +	import_simple(pf, false, keep, ARRAY_SIZE(keep));
> +
> +	/* only profile for other device: nothing to import, but it is not an error */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, "igt_other", 1);
> +	def.devids = other_devids;
> +	def.num_devids = ARRAY_SIZE(other_devids);
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), 0);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +
> +	/* but it can't be used to replace (delete) our profiles by mistake */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOENT);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +	xe_vgpu_blob_fini(&blob);
> +
> +	/* mixed: only applicable profiles are imported */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, "igt_other", 1);
> +	def.devids = other_devids;
> +	def.num_devids = ARRAY_SIZE(other_devids);
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	add_simple_profile(&blob, "igt_ours", 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, mixed, ARRAY_SIZE(mixed));
> +}
> +
> +/**
> + * SUBTEST: import-multiple-sections
> + * Description: Verify that a blob made of concatenated blobs with different
> + *		minor versions can be imported
> + */
> +static void import_multiple_sections(int pf)
> +{
> +	const char * const names[] = { "igt_sec_a", "igt_sec_b" };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 0);
> +	add_simple_profile(&blob, names[0], 1);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 7);
> +	add_simple_profile(&blob, names[1], 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-unknown-klv-ignored
> + * Description: Verify that unknown KLVs are ignored if the blob major version matches
> + */
> +static void import_unknown_klv_ignored(int pf)
> +{
> +	const char * const names[] = { "igt_unknown" };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	/* newer minor version */
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 3);
> +	init_def(&def, names[0], 1);
> +	xe_vgpu_blob_add_profile_flawed(&blob, &def, XE_VGPU_FLAW_UNKNOWN_KLV);
> +	/* and an unknown top level KLV */
> +	xe_vgpu_blob_add_klv(&blob, 0xf0fe, (uint32_t[]){ 0xdeadbeef }, 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-multiple-devids
> + * Description: Verify that profile applicable to many devices can be imported
> + */
> +static void import_multiple_devids(int pf)
> +{
> +	const char * const names[] = { "igt_multi" };
> +	const uint16_t devids[] = { 0x1234, pf_devid, 0x5678 };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, names[0], 1);
> +	def.devids = devids;
> +	def.num_devids = ARRAY_SIZE(devids);
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-optional-fields
> + * Description: Verify that optional VGPU profile KLVs can be omitted (the
> + *		description, the PF and VF scheduling priority, the VF number of
> + *		doorbells, and the VF VRAM size without VRAM), and that zero
> + *		execution quantum, preemption timeout and doorbells are accepted
> + */
> +static void import_optional_fields(int pf)
> +{
> +	const char * const names[] = { "igt_optional" };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +	char *info;
> +
> +	reset_state(pf);
> +
> +	/* all KLVs that the driver doesn't need are omitted */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, names[0], 1);
> +	def.desc = NULL;
> +	def.omit = XE_VGPU_OMIT_OPTIONAL;
> +	/* the VF VRAM size is required only if there is VRAM to share */
> +	if (!xe_has_vram(pf))
> +		def.omit |= XE_VGPU_OMIT_VF_VRAM;
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	info = xe_sriov_pf_vgpu_profiles_info(pf);
> +	igt_debug("%s\n", info);
> +	igt_assert(strstr(info, "Description: (none)"));
> +	free(info);
> +
> +	/* zero values of the other KLVs are valid too */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, names[0], 1);
> +	def.vf.eq = 0;
> +	def.vf.pt = 0;
> +	def.vf.num_dbs = 0;
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-max-name-length
> + * Description: Verify that the longest allowed VGPU profile name can be imported
> + */
> +static void import_max_name_length(int pf)
> +{
> +	const char * const names[] = { "A23456789012345" };
> +
> +	igt_assert_eq(strlen(names[0]), XE_VGPU_KLV_NAME_MAX_CHARS);
> +	reset_state(pf);
> +
> +	import_simple(pf, true, names, ARRAY_SIZE(names));
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-multiple-writes
> + * Description: Verify that a VGPU profiles blob written in many steps is
> + *		imported as a whole when the file is closed
> + */
> +static void import_multiple_writes(int pf)
> +{
> +	const char * const names[] = { "igt_first", "igt_second" };
> +	struct xe_vgpu_blob blob;
> +	const uint8_t *data;
> +	size_t size, chunk;
> +	int fd;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i < ARRAY_SIZE(names); i++)
> +		add_simple_profile(&blob, names[i], 1);
> +	data = (const uint8_t *)blob.dw;
> +	size = xe_vgpu_blob_size(&blob);
> +
> +	/* split in the middle of KLVs, as the driver can't see the boundaries */
> +	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, true);
> +	igt_assert_fd(fd);
> +	for (size_t pos = 0; pos < size; pos += chunk) {
> +		chunk = min_t(size_t, 12, size - pos);
> +		igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_write(fd, data + pos, chunk), 0);
> +		/* nothing is imported until the file is closed */
> +		assert_profiles(pf, NULL, 0);
> +	}
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_close(fd), 0);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-shared-file
> + * Description: Verify that VGPU profiles are imported when the last file
> + *		descriptor of the open file is closed, and not earlier
> + */
> +static void import_shared_file(int pf)
> +{
> +	const char * const names[] = { "igt_shared" };
> +	struct xe_vgpu_blob blob;
> +	int fd, dup_fd;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, names[0], 1);
> +
> +	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, false);
> +	igt_assert_fd(fd);
> +	dup_fd = dup(fd);
> +	igt_assert_fd(dup_fd);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_write(fd, blob.dw,
> +							       xe_vgpu_blob_size(&blob)), 0);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	/* the file is still open, so the import must wait */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_close(fd), 0);
> +	assert_profiles(pf, NULL, 0);
> +
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_close(dup_fd), 0);
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +int igt_main()
> +{
> +	struct igt_sysfs_choice choice;
> +	bool autoprobe;
> +	int pf;
> +
> +	igt_fixture() {
> +		pf = drm_open_driver(DRIVER_XE);
> +		igt_require(igt_sriov_is_pf(pf));
> +		igt_require(igt_sriov_get_enabled_vfs(pf) == 0);
> +		igt_require(xe_sriov_pf_vgpu_profiles_supported(pf));
> +		/* tests replace and delete all profiles, don't destroy existing ones */
> +		igt_require_f(xe_sriov_pf_vgpu_profiles_count(pf) == 0,
> +			      "VGPU profiles already imported\n");
> +		/* ... and don't lose manual provisioning, as it is released on exit */
> +		igt_require_f(!strcmp(xe_sriov_pf_provisioning_mode_active(pf, &choice),
> +				      XE_SRIOV_PF_MODE_AUTO),
> +			      "Not in the %s provisioning mode\n", XE_SRIOV_PF_MODE_AUTO);
> +		pf_devid = intel_get_drm_devid(pf);
> +		autoprobe = igt_sriov_is_driver_autoprobe_enabled(pf);
> +		igt_sriov_install_exit_handler(pf, exit_cleanup, NULL);
> +		/* we don't need VFs drivers, and they would only slow us down */
> +		igt_sriov_disable_driver_autoprobe(pf);
> +	}
> +
> +	igt_describe("Verify that valid VGPU profiles can be imported and are listed");
> +	igt_subtest("import-basic")
> +		import_basic(pf);
> +
> +	igt_describe("Verify that imported VGPU profiles are appended to the already available ones, "
> +		     "and that duplicated names are rejected");
> +	igt_subtest("import-append")
> +		import_append(pf);
> +
> +	igt_describe("Verify that imported VGPU profiles can replace all available ones");
> +	igt_subtest("import-replace")
> +		import_replace(pf);
> +
> +	igt_describe("Verify that all VGPU profiles can be deleted");
> +	igt_subtest("import-delete-all")
> +		import_delete_all(pf);
> +
> +	igt_describe("Verify that VGPU profiles for other devices are skipped, and that they can't "
> +		     "replace profiles of this device");
> +	igt_subtest("import-other-device-skipped")
> +		import_other_device_skipped(pf);
> +
> +	igt_describe("Verify that a blob made of concatenated blobs with different minor versions can "
> +		     "be imported");
> +	igt_subtest("import-multiple-sections")
> +		import_multiple_sections(pf);
> +
> +	igt_describe("Verify that unknown KLVs are ignored if the blob major version matches");
> +	igt_subtest("import-unknown-klv-ignored")
> +		import_unknown_klv_ignored(pf);
> +
> +	igt_describe("Verify that profile applicable to many devices can be imported");
> +	igt_subtest("import-multiple-devids")
> +		import_multiple_devids(pf);
> +
> +	igt_describe("Verify that optional VGPU profile fields can be omitted, and that zero execution "
> +		     "quantum and preemption timeout are accepted");

nit: the test also checks zero doorbells, as the SUBTEST doc says, please keep
them in sync.

With the above fixed:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> +	igt_subtest("import-optional-fields")
> +		import_optional_fields(pf);
> +
> +	igt_describe("Verify that the longest allowed VGPU profile name can be imported");
> +	igt_subtest("import-max-name-length")
> +		import_max_name_length(pf);
> +
> +	igt_describe("Verify that a VGPU profiles blob written in many steps is imported as a "
> +		     "whole when the file is closed");
> +	igt_subtest("import-multiple-writes")
> +		import_multiple_writes(pf);
> +
> +	igt_describe("Verify that VGPU profiles are imported when the last file descriptor of "
> +		     "the open file is closed, and not earlier");
> +	igt_subtest("import-shared-file")
> +		import_shared_file(pf);
> +
> +	igt_fixture() {
> +		restore_defaults(pf);
> +		if (autoprobe)
> +			igt_sriov_enable_driver_autoprobe(pf);
> +		igt_sriov_clear_exit_handler();
> +		drm_close_driver(pf);
> +	}
> +}
> diff --git a/tests/meson.build b/tests/meson.build
> index e45a958e7..5b2f8bb08 100644
> --- a/tests/meson.build
> +++ b/tests/meson.build
> @@ -351,6 +351,7 @@ intel_xe_progs = [
>  	'xe_sriov_ggtt',
>  	'xe_sriov_mmio_regs',
>  	'xe_sriov_vfio',
> +	'xe_sriov_vgpu_profiles',
>  	'xe_sriov_scheduling',
>          'xe_survivability',
>  	'xe_sriov_vram',
> -- 
> 2.53.0
> 

-- 
