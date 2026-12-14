Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B202D606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 18:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RdEJAdlM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66CDE10E898;
	Mon, 14 Dec 2026 18:45:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8475110E898
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 18:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797273887; x=1828809887;
 h=date:from:to:subject:message-id:references:in-reply-to:
 mime-version; bh=A3r2Uv+SHNosQEZpTFOGCBLtK2nvxRvieGvz/obSr9I=;
 b=RdEJAdlMm4sXxAu/EnU/PiM833qmyk1FVDeJs1e5A029EItTOh1XePUf
 4eL0mJ6xXR9/ZfnjTRNscr+U8IEc6H7S73l8eDWQ+jeyQwXLPlDdNiFKt
 Nsa2sH8ktaZBpJBbDKsNaYnC78oD0qbL/pN70WgYOj+McLDY2d1rm4X4N
 LWYDrF6MpofCqCkp0O2zEs7fktdWR16tSnvhAxYNyt6E1yju1I7uidRlT
 Uv8ndymcdNhpBzpS8lpmsxpCeHHrDJVRBasAKh0aVyR/2MXC45ml+KBNv
 1UBLuHfASDIr2dToT9vl0vt/yhrDifctAegjLoDbWz8YXKgY+fybULbt5 w==;
X-CSE-ConnectionGUID: JDfF408pS5ySxj8wXqhVAQ==
X-CSE-MsgGUID: sV27oFepThSMMgepBwUd3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6236979"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6236979"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 10:44:46 -0800
X-CSE-ConnectionGUID: nkpK4sMySj6gRmAluv4zuQ==
X-CSE-MsgGUID: IL1UvKEhSxODSE6XDjF+gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16508037"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 10:44:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:44:45 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 10:44:45 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.26) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:44:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QDafRnXUMi7fdX+6NRBjSxAYLv1pKqCqRMsK76YKz6K9Ur7SNw1xAMeT/aMkiVu5/4y4UOHxmZ7XyOGzRinhTQhrCr9Cz3WdVLoeGVJ4u0yO+tDpvsGYvPXsop7yK6vXTYGwfgzqLPVDXCkQoIyj5r+oOKNNlOWwIY42g0kGDsNiN49wopdkhFsw3ZJu8qhb/EVI6QAmLpxqz7eFbYkwnfTfzGmd35mQRA58BFi4ghWVC7QxG8bukZNcibIWjDNJ2f7cItng0IjgaWC+7CdtMKN2MNrrxsJYU3Znt7v4Bsr0JnH6Ucv5Xrg1Fjw67Rf9uEf9+LI3hujlVZHwrgDoQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A3r2Uv+SHNosQEZpTFOGCBLtK2nvxRvieGvz/obSr9I=;
 b=S6ac8siYf6QpxoOwHfobS6Acwplslh/eaSpOqXB2zggPXgR+B5B9HP4hGaZ6L5k7LiOF1IHZxsz8pLH7s7SIGSpQPlK2iT3aHaGi472WsWw5xU/fWkHS6CC058PEU+NbI3xK2oFGiLUuwaKQP08u8X//4v/r4Zv2gkt9D2KgxRXysk//M/kZZKDg8I+FKv6r2h6LRKqNfx2V6FztjvQyDL4BjZodJ232v6xpsF4HP6hoBmrZHAnlSl2oXU2Im/vd5f9vRJfIiNIYoEV/L2r/YjhRMDKo1RTfoo1+tzCpnQmAPsFLIVQr47oBuFwmusnQYPizn2uMFEIHltOa7cKY2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by PH0PR11MB5112.namprd11.prod.outlook.com (2603:10b6:510:3b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 18:44:38 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 18:44:38 +0000
Date: Mon, 14 Dec 2026 10:44:28 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: <igt-dev@lists.freedesktop.org>
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkZVTEw6IGZhaWx1?= =?utf-8?Q?re?= for Test
 unbinding PCI device while OA stream is open (rev3)
Message-ID: <ayA5DFiyd5tQtaeC@soc-5CG1426VCC.clients.intel.com>
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
 <179706514749.12733.7173124510492255930@d490b13fa482>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <179706514749.12733.7173124510492255930@d490b13fa482>
X-ClientProxiedBy: MW4PR04CA0219.namprd04.prod.outlook.com
 (2603:10b6:303:87::14) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|PH0PR11MB5112:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ce3b5c3-cdb6-4284-3e9f-08df5a124e51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|5023799004|261021135927099003|22082099003|18002099003|261021133027099003|261021130227099003|261021123027099003|261022075727099003|261021121427099003|261028144727099003|261102123227099003|261022115727099003|261026140227099003|261026121527099003|261026130827099003|261026135527099003|261022113327099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: wYDMlOjd+TqmX3T0TRuMA7JDn0YJRk0E99/ikmeMXUmPpkAMJAAcCWMP0s9GVDG1KcsqOVbY/BrcMktd0Rz/Iuqe77vQ3g5p85q7CF/je7tlVZe1Jw/Q8sBWiXmCiy3BwoWFOagi3GQUoB6PBZhz7vLPplImWN6c6stkh5Xs2E8P+QNpW7QAYIwNwJhUhaBWb8rubRvVxeYV6+qrPNNb1MG2SEGjzDLkWwnj+poZ31tSMUX5Q13DH1snGppUywOb5foI7cA5pGEdsotmMjHysaQgNJvIZcQyTKBox06O+KQhR6O/38hCtlAcc2cSLq9OPaqPsteV6x4sNz4kcEXYLZ2PSxttv5Nyi3lfvcSED5rNBpcl3vIZmKJNXx3gLaNfuJA6GTwUAjezOvu5m33YExqHjRE8o5K0SKAlI0iCHbgOz1zb9satuA6Cep16sOdgwVWPsDgmUuQZkA4VGQY1OhOI8QXR3/sgw349APMybJ1aiT8WPX06DbfE74PLYvykIc4lUtbHDZYmCfBWKhApk67Ni87L7AyC+pUnmY1LiBlhqultIRiJ8op77YB4wU1AKljB0X1gbJ/CD2j1G++MfTO0HGoSuZcELxbzpHqL50U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(5023799004)(261021135927099003)(22082099003)(18002099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022115727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261026135527099003)(261022113327099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SlQ2cDN1UjlseW5rQjQ1dU10cVhremRDd1JOUW9xZXRPb2M5L0FnOFlaRDcr?=
 =?utf-8?B?SmhLV0ZiMXg0U1o1dXhHWGJQUUdzU1pwaWRadjl5N3lTSkVkaHpKM3M1TG9o?=
 =?utf-8?B?SGxxNWxRZUJiRnhvdTN1MEFVeEFyR1ZmOFlKenkzdjVCVlZ5dllaeXBpdEUy?=
 =?utf-8?B?ekJHQXljaHdoRDFNS1JaOWtXTkJEWXd1d2FPOVBKSzJQeWQ5Y3dITXc2cWFL?=
 =?utf-8?B?TjJnbWN4ZW4zNTB5SjVNcThEUzY5dm9EVkhRMTF0RTZxZnpqNjJVODJIOWZB?=
 =?utf-8?B?aXp1cndrSGxTQnBteWNDRXN2NVFWa3U5RVhxKzBVQXRkNStSeTJ2eS9aMjhT?=
 =?utf-8?B?M0xMamUwRHN2SzRZSFRrZHgxb0FDcjNYaFdxekxMeTZXRGwwdFNjNHd1Z1Q4?=
 =?utf-8?B?VnBTaG9EWFV2Q3NsaGxmblRvblErQTIwZXkyVlFKZHg3WjE5SGt2cW9ZR0Rm?=
 =?utf-8?B?VTZKNFZrV2UrVXBTNGJjaFlnOTErVEE4WWhxbDR5eGkzVVEzM2E2bmNHL2Nz?=
 =?utf-8?B?RDVyMnlmTWl2Tm45SmFialdMc2srbXh1M1N2Z2c0NmpOdHppVEFYaFptcitk?=
 =?utf-8?B?bG4rZ0Z2M0xUdGUrWlR1MnFFV0xIQmtja1FRYXJHUlVFQjEwZEVDaVljdXVM?=
 =?utf-8?B?amVCVGtWK2Vadm1vRi9BTWlDTis5QlNvcE04LzRxQWIyUDdkTWUyY3lVdHRp?=
 =?utf-8?B?dnJWVE0wMnJyNkVMZGsvV3JNUG1JV2srUjkzbGNURWVRK2Iydm1KQjVMNmto?=
 =?utf-8?B?SUdRa0pXUndGRXRBRjVRWUFvaWlKM0FHK3BZUUI0aE9Ja05ETHY0dGkrckdT?=
 =?utf-8?B?S3NpdVg2QVNNdmMyUFFwbG5oejF3d0xYU0daNXpUK2J4bVYraWtXVzFuMXBq?=
 =?utf-8?B?MlJIbjM4blZib25TNk5ZTUNPWC9FU01LU1hMbkp4ZmFadGV1Tm5jU2tyVzRH?=
 =?utf-8?B?OHkzQlZaZlRuOUVqSEhQZ05XS1dwRUJiSFoxa1JmdFJPUzdic2U4UEpEK0Zh?=
 =?utf-8?B?NGZGOExNQWdGN2FOeEN5T1RXL1VDTnhIVmd4TkdzaWpWRnhzSVI3N3c3V3pG?=
 =?utf-8?B?ai9odzFJbW95S05SWEJsNEc5VkRhaWozZEZHYVFLbXNxbUJlNUdVQnAvSFN1?=
 =?utf-8?B?OUtQWjVSYnB4cmUxZGpOWmt4NjRqL1lZRlBicEhsakpYYkZpeVJqMExXRDdX?=
 =?utf-8?B?T084QjZ5dzFqN00vMzdLeVMwTHh3c3F5SEQvNnRXTEFKc1luSXFHQUdiaXNW?=
 =?utf-8?B?LzZjRmEwS0d1RHRWeWxOZWxzNGJDODNpZmc5MWloYUhqVHBaUnp0MjZWUXZv?=
 =?utf-8?B?RXFBS3BLQi9TbUJXb21LdGtIZlVpejhubGZyTWhSb2lac2hSTFdpQVhuZ2tM?=
 =?utf-8?B?NDBPeDYzVlMwUHZrRXFJR0JLeitXSzBZVnJhUWxRSENsOXJGWkt3Tld4dUFY?=
 =?utf-8?B?Z1YzUEJ5SzJJQW9EY3FMbE1IZzBMU1dQZ0VQS0ZsOXAxSHlIT2NQZmNwY3Iw?=
 =?utf-8?B?Q0d6eFdqRU5JQUVwTXBmci9IMGRUckQ0Zi9taUdrREtGM3dmU2VzVGlVKzVS?=
 =?utf-8?B?M2dXUjNETTRHWkV2dnFXemhGN0ZNNE42VDJKYWszRkRhQ0hPejNDWUxBTXRs?=
 =?utf-8?B?bElMVURsRzlCMjVDdk54SmhiMkVjeU9KdUIyNVoxMnVkYmRtM21FZ2xmcGhN?=
 =?utf-8?B?THpUeGZScFVZbTJhM2lpSS9NMkxjelliWjdGTWRZdVNlNkJ0RUJCR1Y1TGN1?=
 =?utf-8?B?ajVlZUl5WEVvOFhmemxaNmF4YUdEWnY2d21mNjZPTEdxMXJ6Z2RQaWs5VldU?=
 =?utf-8?B?LzlnRmVhU2kyaG1jM1REL0grZC9JQnRva0NnN3ZIV1c3SlJ1NWgzZndub0lV?=
 =?utf-8?B?V1ZodmMySmIwUnBmM01ReitmcnFlTEZDWkRTb0RXakxERDc3aVZlM2NnKzJ0?=
 =?utf-8?B?em1FV294TFp5WUxhRUtOUkNCc3F0UXpKZW1YV3RlK2JQY3NMbkpMUldyT1Na?=
 =?utf-8?B?SVdOUCtZS0dWcVR1ckVBcHBoMHZFWVM0anNpNWIvUUdXLzhsVHE2Vmhyb2dQ?=
 =?utf-8?B?dXRYaEUyTkNyeERkODl2aTZTVGc4ek50cWRJVEkybzQwbWswRzNnZzBCVW1n?=
 =?utf-8?B?eHF4QUhETkpyYjdudHQrU3R0T3ZnMG1FUnV3NWo3T2ZUOFRZc2tqY25Gb2F3?=
 =?utf-8?B?K25CS3EyNGtxNWROM0pJVHZ4OGcwcTlpQ2ZCWTA5R0dTMmxYc05DMzJncFBx?=
 =?utf-8?B?RjlGb0wvWWpKNHU3K3JsTmErK0ZNZkU3UVk4di9uSk42enpETkJqcC9sb2x0?=
 =?utf-8?B?bXJtZ2Z0UDRpMHE3VVgyUWZGWEVlRGkvaUlhaHRFcFlJdUNhbW44d1A0Ukx6?=
 =?utf-8?Q?YGFDu4fdwEhqiQhxbGxrCz0AfG1AJnPDS6WrS?=
X-Exchange-RoutingPolicyChecked: cmmr2SDhZmCfy1k3+iFLHU4wwujLDpazwzBo/cN5kqS7qeCYWq2w7Vz46QMrCAmF5gurrEwugp1UBrhXarT7mjvfQMxRWp7Cc83UIusnIfw0Ls05YBwEOTwe07XVaMDR8V9bMYX7HO+yzEeSUiieUITY/N1j6gS1LsVoQ9vpoVWs7nv7tv524H66QmLvVjkhFilQ+w0ftJLS8DklMRwZFGetPeg6wrba4B/ThA5v/BEHXLVru3KJcplb7+aE9cLAHpRrmtYQSxwt3aeDtrdL/nDvTg7HYLNxyARzEogOSRR2fWpFlcQeZT5nI1xL/iwMxC1BrrzYsN3kk2kE+udRVw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ce3b5c3-cdb6-4284-3e9f-08df5a124e51
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:44:38.2233 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n2jsSVhkj1ck35KvUldzIjy/kCPeCIz13w6ii84STXsc+mMtw+RGWkFDoTclEcUrTBQsyxlmP/TtAzdSm4EG92I8YYJnE62y1mNl6EwL2pw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5112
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 08:45:47AM +0000, Patchwork wrote:
>   Patch Details
>
>   Series:  Test unbinding PCI device while OA stream is open (rev3)         
>   URL:     https://patchwork.freedesktop.org/series/177301/                 
>   State:   failure                                                          
>   Details: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16304/index.html 
>
>        CI Bug Log - changes from XEIGT_9235_FULL -> XEIGTPW_16304_FULL
>
>Summary
>
>   FAILURE
>
>   Serious unknown changes coming with XEIGTPW_16304_FULL absolutely need to
>   be
>   verified manually.
>
>   If you think the reported changes have nothing to do with the changes
>   introduced in XEIGTPW_16304_FULL, please notify your bug team
>   (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in
>   CI.
>
>Participating hosts (3 -> 3)
>
>   No changes in participating hosts
>
>Possible new issues
>
>   Here are the unknown changes that may have been introduced in
>   XEIGTPW_16304_FULL:
>
>  IGT changes
>
>    Possible regressions
>
>     * igt@core_hotunplug@hotrebind-with-load:
>
>          * shard-bmg: PASS -> ABORT +5 other tests abort
>     * igt@xe_oa@map-oa-buffer:
>
>          * shard-bmg: NOTRUN -> ABORT +6 other tests abort

This failure is fixed by:

9d9f429ed638 drm/xe/hwmon: Remove registration_lock

and it's not related to the kernel/igt OA series.
>
>New tests
>
>   New tests have been introduced between XEIGT_9235_FULL and
>   XEIGTPW_16304_FULL:
>
>  New IGT tests (6)
>
>     * igt@xe_oa@unbind-rebind-stream:
>
>          * Statuses : 2 pass(s)
>          * Exec time: [11.51, 12.71] s
>     * igt@xe_oa@unbind-rebind-stream@all-units:
>
>          * Statuses : 2 pass(s)
>          * Exec time: [2.21, 2.51] s
>     * igt@xe_oa@unbind-rebind-stream@close:
>
>          * Statuses : 2 pass(s)
>          * Exec time: [2.36, 2.55] s
>     * igt@xe_oa@unbind-rebind-stream@disabled:
>
>          * Statuses : 2 pass(s)
>          * Exec time: [2.44, 2.60] s
>     * igt@xe_oa@unbind-rebind-stream@exec-queue:
>
>          * Statuses : 2 pass(s)
>          * Exec time: [2.22, 2.53] s
>     * igt@xe_oa@unbind-rebind-stream@open:
>
>          * Statuses : 2 pass(s)
>          * Exec time: [2.26, 2.50] s
>
>Known issues
>
