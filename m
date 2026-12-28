Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1C2606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 15:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Da8sv98/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5284D10E656;
	Mon, 28 Dec 2026 15:57:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8181210E656
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 15:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798473405; x=1830009405;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=UOa+osv8hjTBOxXqkCbMcx/WjM/ciiKSck5iIu2VJfg=;
 b=Da8sv98/djwz8sSucesBBLkpyvys9i/TmUU1QP6bxqEbKD8OiyWf6xfu
 jvmlI1XAQx/Q1G1gvOQfxmyXo/APkiahygPUD+Gxogs6VTojzTNW8FzSs
 K60uVgMDcT0544L5yj/alD2PIalALIcpr+Ak3gxI4FnUoQA0KNJkfaPm1
 l64rChs8GC73Q+IH6hD6rQ6hOrCXgm3tq+4+gVZ+v5mMevi6jD9ZKAJf/
 1Jk0+lRB55GVDB3l76rAGokQeWh7vI7RDQjGCNPWQUaGuuC/wOlZbhsXu
 EFhSifM3/x3Qcqz7RaDPL5Xr2kqI3Skt7cEVHFnhQC5L2283gxGNQoQ17 w==;
X-CSE-ConnectionGUID: BeWxfbd3TI+ZUhW/XtW/zw==
X-CSE-MsgGUID: OvY9G/OaQHuyY5vz+CZkIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7473208"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7473208"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 07:56:44 -0800
X-CSE-ConnectionGUID: lQBKPWajQwixLl8zdIm5Sg==
X-CSE-MsgGUID: Okck6FNpQi6C8bSJX6VneQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20582204"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 07:56:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 07:56:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 07:56:43 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.3) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 07:56:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l/Ray81K9qqKDHzIWk/STeDkJvQYlKFO83jucgK5c2a8a7E+SrEeoQrTjOu8X72B3sCY/2qAR38dvyLwukGa1+53WAwdW6Bug3AMPXM+hcGEjQewarNEzYWrjPpD8UYUEJRK/5kPY4cjtL9GIUkAeMi81ts0E15y4/GvLpqUc1p/V5EU37EzVkLu+ti6cAFK3MDThl8ePH94JX3/mBOoxyb3D2Zzt4SieW5uJf5vR6N/y9opemT+tvqZv2mkX6ntc5Yz9K/31QA3vBRwoBYdDXbMYhLRZohctV7qxg0WEVvoR6ER6WkfgkYq1qO3rMjKp42QPtewcS9X/g7SduhyTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UOa+osv8hjTBOxXqkCbMcx/WjM/ciiKSck5iIu2VJfg=;
 b=GJDup7qxgOl76QhfYmofQGsSPSDtCxobW44Vs+uc8wVocG2kxqyZIDt+dxw8gX5qh4HgL+RViXO/mCf5BGX3lIvxuknnMC3Rt73rBrH9remayAYugtxYiEeUjcpUeDJZjfMzqph5C0ezBU191hw22s9FdhT7fX64H45G+e4EouSoLC+fqKbScGPFM0hGYH77fGJzJLH9WHlsLwII16pLUmOsK2ij1KhnQTWcOoOEN+iGCmxSPrjVPfaumJfryGv4wRYMvz3tjeM3EXUxi/cSyUYcnq5ByIrIlo9TYct6c2GLMQBx3zilJNVUncoQ0pwugiIK4hIhkOiWp6qJuzYlPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MN2PR11MB4757.namprd11.prod.outlook.com (2603:10b6:208:26b::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 15:56:40 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 15:56:40 +0000
Date: Mon, 28 Dec 2026 16:56:37 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 9/9] tests/intel/xe_sriov_vgpu_profiles: Cache
 valid profile sizes
Message-ID: <20261228155637.j6qstd6ptpzzmrh4@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-10-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-10-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: LO4P265CA0117.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MN2PR11MB4757:EE_
X-MS-Office365-Filtering-Correlation-Id: 5771ff44-6c70-410a-9453-08df64fb2989
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|22082099003|18002099003|10067099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: nPZ41aFDWFvjISWP1SQrjdipx3yAZlODB1JLTVhJMYUcySQmR1CZO/7ICMtAq1NSEm8GRIK+dC+QD9UdEZu7knt5cOdNdnWRxNyOOT6MdHBM9dx7+62SNSh2Sfa0W+oHvw8OW905FmqFJbPyoHzw/kEhAivrqwQaRF97UhpKctb5hX8ErsQrxPSyXJPJ2+wNelKxbG/65rkt0GsIVwU0Uweo81wWM9UNClNGJrvSN51xA7pAvXGVuJI7e6X7xqsina4qkswmeK8QbE1AY4oYd4Z05pemG4z4Vg/SAVWsiEe02bqrxSWOV4esyCL6DcbmD3KdFvygWDxMzFwo0BWQ9S6wiL+CL5ZrGsmL5p+cM/ygs2h/wtG6etgkwpgi+c48Z0Kw5xsZZ/EQBc4MrEwp28iEvESmzCXJ3vpTuxgsbjeGDw9ibiDNHqjti103GsDVBsUT/5dJSUQ1zNhoLKB4L8qfeLIrtiT7HcEQxXCSaIh2pSpiaeNysWI/R+zw8wzef7wtHra+q8X0fmur6L01R9cM2XgO0JpCpwuVm1gLReBKGQYXP6sQefrIPCncLoVqPG26w5eWjeNMw6iVxVAdZ4SlY985cg923n4Kapn4QUIMx/wV1SZmwjRd3J/OYlgxnLVgMSsaMCcfE9JrboKqGoA2JvBSAPJyUaZZIYgH7cI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VTZDWHJKcWZ1eWNqYXBoTE96MEhiMkozSEVUaytGVjdHbEhwM1FJN21Ed0Vw?=
 =?utf-8?B?V0ZnUEhNbFVlSVlISkNQQmxYTGhUMGRWRVRnSVpZSTdYWGpvZTczR1pDbGJ5?=
 =?utf-8?B?ZHZwci9IWHk0L2NoVkFwRU85WFVEVWRNVDdUUzBHNXVvemkyTXdIdWM3bytM?=
 =?utf-8?B?QVl6UURlS2EvRFFzaHMxNFhrU2xiUjlhTGJLZkNiaWV1aEF2OFVtWGNKMFd1?=
 =?utf-8?B?VHZzRHZRa3ZVUHF4TnpoNTdjWmxwZ2JEK090UGxzSkNDR2JnZEZEWDhIOW8y?=
 =?utf-8?B?UGg5UG1La0p3R3VkejhlQ0lYcUpCTEdUalBLMTJMVFR2K0xLQ2RlUEU2RnRk?=
 =?utf-8?B?aWlhdDFWTzkrVTcySndpazBZT1h5dWxwdXRGTlBPd0lTTjlNYVVnN2RLSUNI?=
 =?utf-8?B?U0c3cU41TVFIOUJIeVQydlhLNEsxVUlZcjd3a0NwUWdTM3lyaTJBSUxkZ2t0?=
 =?utf-8?B?UlZlL3dUaTlVdy9idHp4K25COGdJU3F1TmJzMi9RcncrYThybW0zMjNPb21x?=
 =?utf-8?B?RjlCNmVLTGtVUFVXMTRLU1JvL0NZZWVWaVQvTjhXQStUWitSbHZSMzRsUFNT?=
 =?utf-8?B?MkpXdmpYVnNYQ3h6L0RTMHJ3L2s0dXlNUElseTJBakZUU2lIK0FkVDkrNVl6?=
 =?utf-8?B?OFA2aHlZbFZMWUV0aXVmSjRIdjQxUEZlNENIYjk0UWM1Vmttek9JT1RhaXFn?=
 =?utf-8?B?R004bDNiN2pjKzByN0pMSHJNSTczSEZlODBZY2cyNFQyU3h0UVlZMm5EZkQz?=
 =?utf-8?B?dHVJenExTWFZeHYxM0tORkIweW1TOENZVHBYNFcvV0tTVzM3WFhuV2h6Uzdv?=
 =?utf-8?B?dG1RbEcrNytlak9zc1VIVHFwb0lOYVBpb2NaMTR6cFpPVzh5VGp2NlMrVzAz?=
 =?utf-8?B?dTBoLzBacXErRGxacEZMZWJxdit2YnF0cmtYR292WERlN05LNGxoTE5JYUp0?=
 =?utf-8?B?RXp4U1FiSnZPQWIzM0ZLMGlZcERQMzlwdWcyNCtQdHFkV0wzTjVwNzlvL0pB?=
 =?utf-8?B?enU4QStiaTh5ajM0Y0JIOUUvNWM1dDlzeStkSCtYUU5RZllVYXVWVS9URWpP?=
 =?utf-8?B?SHJWSVBUQXNBbjZVekFyUWltOUl0THFldS9yWS9wTld1L1o4aEovd0ljZFB6?=
 =?utf-8?B?M3U3ODQwME9xSm1oUWJRcFJFNm9nWXNYRWdmQ1dwZFFOb1AvTVhLNS9KVFl5?=
 =?utf-8?B?ZkVOS1BhNVhHcW5rWGljQ2ptVFl1UFhkREpzeGdGTW1OeXpudGUzNXV0c2hD?=
 =?utf-8?B?b3I3dmxGTFZTazFUYkF0TjdpVmtIWUgrQ2V4SnAzTzFxc1hsVnpkdnpsSExm?=
 =?utf-8?B?R1RVaTduUlZKRnpUV0ZmRUVyWUhTaUpNcjVkSzVRalBRQVc0bVFnSTdIU2d6?=
 =?utf-8?B?RXptNHloSTg0LzdsNWVjYmhnaktyaDBQQi9UZW9mdGFkWmwyTi9PbVc0amVH?=
 =?utf-8?B?R09vRHJTNDg3a2ljNHBkb1VmV0tpUE1QNjJrQXEyUlNOUEdzaW4yMG4wTk8v?=
 =?utf-8?B?b0VBTkxaeXFnb1UyVzRSSXg0cmxBS2ZEN2xvMEZ2Q0dTLzA4TjhJOHF5c1Yz?=
 =?utf-8?B?V0p2TFNHTk9rV3hlR1dMVlY5MWJKWkMrZGZnRmtVOUJnZm9OVEZlOUFkdFRa?=
 =?utf-8?B?enJhZzVzSklpMUZKMzNYajc4eVZkRTkyMkRobGpUUEVSdkllaVY4S2FzOTNi?=
 =?utf-8?B?ZEhiVlpiNGgxbERwK1hhVGdrN240SUtjSTFPVDk3cDkreXY5RlNGVWdpUVMz?=
 =?utf-8?B?d0tLdWVuV1piZ2JFNkp6MDF1Mlp2R2ZPdmxOamFRck5IdlJIV3VWNW9qcXBL?=
 =?utf-8?B?NjJrcDI1UGRWVThwU1hESnY2RDhJYWRUc2IxNFpHZjNzVElNd0k3MC9VTlNJ?=
 =?utf-8?B?Ymw4V3dydFEwVGNocmZTVmFhRW55cmlRdUpmcEdyUHhsNEFQa0R4TkFkb0Z3?=
 =?utf-8?B?ZldSOVUvN0xPekhpYk5HYUlOZ2xtUjR3V1lBakkzSkMzS1gyQ1o1c1BwUUpk?=
 =?utf-8?B?NTBlUnVSb3lJMGwwdXpLbEVjZzQycFEzd25FR0c2OVlPYnc5dzdVdXhzd0dX?=
 =?utf-8?B?U0FJb05rVEVveWlxbVBMekNRa2R0clIyY3pqRGRtWGFhZTJFdWtrcldLOU96?=
 =?utf-8?B?U3VQY2NDcjhrYXBYK0NKMm44a25WTUJ3L0pRaE8zeThycWh4Y1Rkdk84SGhj?=
 =?utf-8?B?dVZxUU1jWWhIMEQ3Ry9QSUpPaUZCeHNuV21vWXVtK0cxR1Y1b3BQZGxTS1hy?=
 =?utf-8?B?RTkrbnZ6TnhzS2gzeGxSU3FCcUNGVGJac0pYV09yRDN4anFURUpUUFIyWVh2?=
 =?utf-8?B?QzRVVFhUTzlTajB6c0tXWHhRUWswdlBLeTU3VGRIK0xtMDUwc0NrTmFwb21O?=
 =?utf-8?Q?7h3ltBbSJ+WlTXjI=3D?=
X-Exchange-RoutingPolicyChecked: Q0prpUnGUx2Qd9gQQgLC48frJQcNW54gxLkR+CJHzzaHfY3VnqSr1T1v9TRl+m++ZC2j7X+EjdOIv5DqqvNd+JEJjobmp2EXokDd+9If4CLpFUFODneWXVypNj1/mmK0/2A+ZrHyIIJEUvU4TCot+VVdcuT5WeDy/uwC3SqF4ed6bBJ5wMNrp8BsBkxbkeZ+CTgdAwOudrGW6mk/tWgTdGcU+p0R56WpSLJWlPGcUlSSFO3ugO+u4piZS1mTeVfqFULe+MnYjq/hu8NPP7HKS/vF9ECwJm1jSMYoAS5dTOtWrfzFjFPw3M8vN0Msibc3b3AJnqBnrflxrIBN9RLArA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5771ff44-6c70-410a-9453-08df64fb2989
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 15:56:40.8025 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 26mnqe5O/9ZF1Qy4LMBI8RJkinX7C11PX+4v5s7q3Tgw6MiQ65An2djU+mmv3DeZ3xR++lOJaVdMj0dvO++gTs5eZprv3lkcMciExqd4WZM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4757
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:34 +0100]:
> Finding the resource sizes that are valid for a profile means enabling
> the VFs with the auto-provisioning, reading the quotas, and disabling
> the VFs again. It takes seconds, and the result depends only on the
> platform and the number of VFs, but it is repeated for every profile
> created by every subtest.
> 
> Remember the sizes found for the given number of VFs, to shorten the
> subtests that need more than one profile, or run after others.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index 487b5c44e..77fb95d8e 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -698,6 +698,13 @@ struct vgpu_sizes {
>  	uint32_t dbs;
>  };
>  
> +/*
> + * Sizes depend only on the platform and the number of VFs, and finding them
> + * takes seconds, so remember them for the next profiles of the same test run.
> + */
> +#define MAX_CACHED_VFS	64
> +static struct vgpu_sizes cached_sizes[MAX_CACHED_VFS + 1];
> +
>  /*
>   * Profile sizes that are valid on any platform: take what the auto-provisioning
>   * gives to each of @num_vfs VFs.
> @@ -706,6 +713,11 @@ static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *siz
>  {
>  	unsigned int gt;
>  
> +	if (num_vfs <= MAX_CACHED_VFS && cached_sizes[num_vfs].ggtt) {
> +		*sizes = cached_sizes[num_vfs];
> +		return;
> +	}
> +
>  	restore_defaults(pf);
>  	*sizes = (struct vgpu_sizes) { .ctxs = UINT32_MAX, .dbs = UINT32_MAX };
>  
> @@ -733,6 +745,9 @@ static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *siz
>  	igt_debug("%u VFs: ggtt=%" PRIu64 " vram=%" PRIu64 " ctxs=%u dbs=%u\n",
>  		  num_vfs, sizes->ggtt, sizes->vram, sizes->ctxs, sizes->dbs);
>  	igt_require(sizes->ggtt && sizes->ctxs);
> +
> +	if (num_vfs <= MAX_CACHED_VFS)
> +		cached_sizes[num_vfs] = *sizes;
>  }


nit: before this change get_valid_sizes() always called
restore_defaults(), which also deletes all imported profiles. Now it
only happens on a cache miss. It's fine today, because every caller runs
reset_state() first and imports profiles only after
init_provision_def(), but now the side effect depends on which subtests
ran before. Maybe add a comment that get_valid_sizes() /
init_provision_def() must be called before importing profiles.

With or without that:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

>  
>  static void init_provision_def(int pf, struct xe_vgpu_profile_def *def, const char *name,
> -- 
> 2.53.0
> 

-- 
