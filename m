Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A72C606A68B
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N1z37hn0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1AB510E280;
	Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A84610E280
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 09:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796982165; x=1828518165;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=URTvdaTnWDZnG2LIcS1OBc1DWx/e815T9bVZp8qk3Zk=;
 b=N1z37hn0uOz2pVfQ3nH0AISWn2gqJNR4yYQEP5ONorgebQhg03ODoqu0
 3iW3sBTfYfgfdm8sGdJ0YxHOxHNHMYUy7/XqB1LF+/J35PHgwQmr7h1IV
 BGQKsgr3G28izksQemQJhQ5xAlzOVpwtYeK2I/UnSKiWdxO9oPL/88vsU
 vZrn7BTlBo3t3a8Zr2Zbm6AuY849ClGaoKuRJXwSa6BxVSsQGVxDLyd5L
 ttDIxwK13Vf5NrLNSISOrRoQMCdr1+jDViW5bbt5aPbLZJh99LYZxgzkx
 lPoqKO0qG4jkzDWR8U3K7aWNP5zvps1KSj9hldUQymPKsyeatNKjcFrRC g==;
X-CSE-ConnectionGUID: 7j9tlPhpRUmgSE6q4b2Uyw==
X-CSE-MsgGUID: hJpEBGxDTnyS6wUVFahSjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5999165"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5999165"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:42:44 -0800
X-CSE-ConnectionGUID: MaWtj7A3QjaCeK022Q6njA==
X-CSE-MsgGUID: Z3YA+IhQRniU+aguwnlNIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15941627"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:42:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 01:42:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 01:42:43 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.38) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 01:42:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K64G6LbLnLjq6gKarRiRALASK6KVakKuteXL9vr/Scxm1Kt6XYsj9s76mArY8NFIj+G3qfsk8B3eIzqKkGNDX8xiTRtgxiA/rjII7s347yz/aITgcT+j3bsc1AqMeOn8/PjvJEJ3DOgTEw0RmaSar6U8m1c+CNewue8HqDgeN9nANPsJAo/a1cQrjuvejAxQCax/kUpNstxPOTRot9XXcD6jtOYzzxAXDUQtl8nAky0D+uQLn5kBTgZZzTj5DfV4b9bDB4u/WHzejjayEGl9qIsWxjs8Pyk1gnltL3RKLVOSDRJYEAO+5jU+MNN5shPPNd1KKuL9pEpaou7RLinG+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=URTvdaTnWDZnG2LIcS1OBc1DWx/e815T9bVZp8qk3Zk=;
 b=aIxNARQMMgx0+ksn/rBOIaXC+T2WTRTWd3sbCJ+NuX/OSxp5c/0d//00DyYx92LX6Vall9WHAkDNO2jZMXm8lHeXx1u9FurWweZegJCRLJljULRRgnEGIIrvpS98aGnUmZZBjZewP3IWZGrWgKq6RJ67O+838DRMbJODqBWUzB/GQ72F4+PIh0A+4hyXUdMbwvGIuvDJOt4m2iAyiVtxCRNXoeblO9qZtgdcrcPn93z92l0Y2O+FpgKRYn3oh0SB3hXkctJWkloDHxYME7KWEFGSZsPehIYC/Ido2OPh+lJYaWKfGBhEo0Z+iJlSjppIOQHcn4zZ1GO+3YCGflJM9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB9534.namprd11.prod.outlook.com (2603:10b6:510:39f::22)
 by CH3PR11MB8444.namprd11.prod.outlook.com (2603:10b6:610:1ba::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 09:42:35 +0000
Received: from PH8PR11MB9534.namprd11.prod.outlook.com
 ([fe80::16ca:6958:c9e9:a266]) by PH8PR11MB9534.namprd11.prod.outlook.com
 ([fe80::16ca:6958:c9e9:a266%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:42:34 +0000
Date: Fri, 11 Dec 2026 10:42:28 +0100
From: Francois Dugast <francois.dugast@intel.com>
To: <himanshu.girotra@intel.com>
CC: <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t] tests/intel/xe_exec_mix_modes: Initialize spin_arg
Message-ID: <axvFaWxllfajiRxM@fdugast-desk>
References: <20261211093241.313177-1-himanshu.girotra@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211093241.313177-1-himanshu.girotra@intel.com>
Organization: Intel Corporation
X-ClientProxiedBy: DUZPR01CA0274.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::13) To PH8PR11MB9534.namprd11.prod.outlook.com
 (2603:10b6:510:39f::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB9534:EE_|CH3PR11MB8444:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fe700c1-a56a-459d-cb1a-08df576b15bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261009223027099003|11063799006|18002099003|22082099003|56012099006|261021123027099003|261022075727099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: D2cPYW0BwNMqIltbsJyDaQdNQNEGUbMJOPmtaU02OM4mdz/1A6wHzIih6NtHKltpo4imNrBZMo7QlFotUzzmVkWxblwSIZqTiXv4wEDtUxX5LPxj19Agl8pV2E2u15RBGEDlz7G8GOZADE9ywUAII3hBfDfLaFkxOKCrIvEWOMG1zhNIkUrhON9wbcYJkk/GRtkdZIuYN73dipw0rkm2w8JSj4BFWDUWbD9aSveoHU/PH1uoQkMANZs24Ap6SnHFypjNGnHe9nHowepabB4+DDwZ3ajLOjQBooarJZNyIV8K7No/brDcnzChJucaL+Gj8SGys1fYSN2Tx4wSGvvjuONewnPJ7Hu2SfVTr89P8zvgI6cekfTfyjZn03tH4crSZ9MffOCQL66J82E3xOQ+kbWJTX/u+4bkBzqWudRqO8K/DinnvleW+Lv1oXHXW/ARUVrAH9y7sekyCPchnFdRMS845zEbwCqz/edSndXBt/3hydu1923VMTTIBpT/QbQF2G2nuuPSg9rNJEpQzqZs+aAiURzdG95PnUzBwiIIxf2q1+2bJJEpJUUooCjTbI9pagnzGZpfrop0zzlAayxICmGqJ6BwLhlQzxmaT6jbI8Ay+63yjCGh73JANb7H3j/0/a9B4cBvuQcfe4dgOxTS7A7tGRQKXiFHX7q0hPYD/e4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB9534.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261009223027099003)(11063799006)(18002099003)(22082099003)(56012099006)(261021123027099003)(261022075727099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6WETZcAz/h58az1zlWXCi1oghb6x22t33Jz5K+pPFRh0dluX2A0oOMi3JjVO?=
 =?us-ascii?Q?Q3C3iVtuRASofqaUUuy4tjuOmOA6j+GF1FShMRzIGMc68uwGKSM4tHZK5P0d?=
 =?us-ascii?Q?EF62B57iNQinY/PQTzWq7HbrrX3Oq/VqF9nJpNOppVQS4ns3BAHFna7kxruP?=
 =?us-ascii?Q?af0F+tMv/vcc/bxHK4mSAUf7qOoN/+1oy61el0riz2AQtN+R8vyYOwkKXber?=
 =?us-ascii?Q?0QfWlFyRxXmAKUAm0uiJ1fy+mDtHSlfIUe4j7W/4pRrTNY+YSMiAaCyve0zu?=
 =?us-ascii?Q?aZSODnSV6WT4ZxEST9AeGB8LrT2C08QfnSWE4iwEUDNbd9ozNUzmfVXPv5Wb?=
 =?us-ascii?Q?r1X5kqQyVQuBSN+sRjuJtooLSDHeodxymtTbs1sIb+v5NnjA8ornIUZR8BaO?=
 =?us-ascii?Q?0Zl0FUXDkw61dcL3OkJFdSJXNxjYk2q+KZGsGgGJL8JWmEAwvZkvL5jPycW0?=
 =?us-ascii?Q?M2IYazv/AtSx+7NBBuJoa0ghool02Men5JpIxq4fFgr+YRMo4clae/YbmUTG?=
 =?us-ascii?Q?kX4WXKN6ZpEhV+ZDE4XyysrzJMgrJPWXMtYhiRNCoay5j9OPWebySIQPFhlt?=
 =?us-ascii?Q?KytI1nOhvRgtTsMwyjL26R9FZJxZtibTJ5t2ZxKLGA04fb9PHarYaSlmGhTD?=
 =?us-ascii?Q?FlZ1GIc53esuUWXSsJehWCBNlCpgnnoRHcK38WQ55SbjOxVx4o5tokHay6dA?=
 =?us-ascii?Q?IeS6KhwUdctNl70nG60yqN4jShn6a61IXKsW3OmymDhrkGYPwI16SZ1IhFXr?=
 =?us-ascii?Q?gKOz6zROA1AZ4YP0zwWzgnOf/njdeyg920/1T2k1/TRAFNAVT6mSfD1Brh31?=
 =?us-ascii?Q?44Kq/NS5WE8hkRtAsHPfv4wXT4x7sGCDvpaCi5xHXrAjGcuJjTGOFDXqdsyW?=
 =?us-ascii?Q?+joYgLQO78IvWoVcTPuh+ZNC1wYmRxnmiweTxFubb3xwSoylce67cloPkcmg?=
 =?us-ascii?Q?gYrnpGpuym7qmQbFmMFQeGEopo6SS03RSA03ouWOwsmkeaX/+5Np4q9Cw+I6?=
 =?us-ascii?Q?z4AobqligYmSclUcSEvQyfP0X9sblCZk6JowBpmYz5CKSHm0lZQqslvmacb9?=
 =?us-ascii?Q?UR4pw3sNDK+ZgwCjwjjak1LT2/D/17pbDA7cox+KysT6rdAiYQ5UZBbq7/BL?=
 =?us-ascii?Q?kV8U317d+kPCDnoX0igzs1BMBnC1JqxHf8WG/QDNeLSJv0VjNhehKTlFszFR?=
 =?us-ascii?Q?XnR3lHPMGatHurBJ+JezdINbzcEWOS9bqAX0PZzcC5J9IP+6bd1t0JGwHtzv?=
 =?us-ascii?Q?YJsyMw5CXt6kh3Pm2a2KDxduVNc1d7ww6jjcWd15/oQt+jNwCwSTowTOOLKG?=
 =?us-ascii?Q?qkROk2bEloVgfgxgu8+Nhq504Zqe8suXE8IeD5qcQrxbAjA2Q5Y7n0IQPsxc?=
 =?us-ascii?Q?X8lDegKznI0gCTw2aHRKDRSPhUZqC4Ge1ZXRtGQgcz/ZcoMlJgpUA8vSn1Zg?=
 =?us-ascii?Q?oUstgVnbvr2yWTMtT3Klr9lZh6lJsYdPGo3EtdoyQ39s5KnsMxJluk/2VOMB?=
 =?us-ascii?Q?U3JoXa8Eh/NJDpR09hhBXQ78MEAT+bY4Rg6zQxTMjZhC4IgN/wSJ0hethqS1?=
 =?us-ascii?Q?Zb7AfUR2EUyqJs4kL/IRTS3wr/q62nFM9rA7IlnwnozPPPwgi9vypwlhf9wg?=
 =?us-ascii?Q?ijh80qcxCjhDjzQ/u5mOTbdr9wlvJZuRnfUThVBshyYTupZ8ajzfyQOUDWRg?=
 =?us-ascii?Q?oFnm4jcIN4xlIeZU7FQRQT/FLhL0giudrm3gNq37gYLfLRx0AvpwREogVQaQ?=
 =?us-ascii?Q?ECRdkkrqVLQ+8RwUqGAw34hyI/a36IQ=3D?=
X-Exchange-RoutingPolicyChecked: esOW8in+3hUrftCaXCWPSLzTgBT98LL91PWT3XGR0/9XKWucDwqqtN7rp0rcVJ3/8XCkFi1bSZoYPvOZD92pDqiaIU4tNuFrpPAVJZFsRuE7jrMpj4eT41vSLzWI+6XvN3sAHHceADONQ7SRNTDObJSzOvj34up3kNFkgCkKqEvmDGaKQ/VWISbzfzTegc4gT82pA+ifxYY6FGuYF2dnGywMYLuSEKInjfT+tw4gbImYoL0qd5IvBsMpNnPUdnhtjLLAUEsXf35MbWzWxXiIACbmRUNu6v6EdZOfsWy27cctvIOThuE/u2Wvi7vlvb/izIybDPUYtEkqPeySvdlpZA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fe700c1-a56a-459d-cb1a-08df576b15bb
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB9534.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:42:34.8472 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XG6lDOeYNhz1G/PAhv6KRSMo/0jbmYTi64YR7HVzVFJ0nNZN4YlA3hUPSxDwAc2aSDiDRsYdvwSnROYCj/KCyBsPzr2oHbvadYTaNiERJSw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8444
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

On Fri, Dec 11, 2026 at 03:02:41PM +0530, himanshu.girotra@intel.com wrote:
> From: Himanshu Girotra <himanshu.girotra@intel.com>
> 
> spin_arg is only assigned for the spinner-interrupted dma-fence case.
> Otherwise stack garbage is passed to the nested run_job() as
> dma_fence_job_spin, which then calls xe_spin_end() on it and crashes
> with SIGSEGV in exec-simple-batch-store-dma-fence and
> exec-spinner-interrupted-lr.
> 
> Fixes: a76192a56eb9 ("tests/intel/xe_exec_mix_modes: Remove absolute duration value")
> Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>

Reviewed-by: Francois Dugast <francois.dugast@intel.com>

> ---
>  tests/intel/xe_exec_mix_modes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tests/intel/xe_exec_mix_modes.c b/tests/intel/xe_exec_mix_modes.c
> index adef8ff2a..e1d649a6c 100644
> --- a/tests/intel/xe_exec_mix_modes.c
> +++ b/tests/intel/xe_exec_mix_modes.c
> @@ -159,7 +159,7 @@ run_job(int fd, struct drm_xe_engine_class_instance *hwe,
>  		igt_gettime(&tv);
>  		for (int i = 0; i < NUM_INTERRUPTING_JOBS; i++)
>  		{
> -			struct xe_spin *spin_arg;
> +			struct xe_spin *spin_arg = NULL;
>  
>  			if (job_type == SPINNER_INTERRUPTED &&
>  			    engine_execution_mode == EXEC_MODE_DMA_FENCE &&
> -- 
> 2.53.0
> 
