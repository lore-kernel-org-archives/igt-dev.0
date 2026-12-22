Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30BD606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 06:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DrzQ1mzb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7777410E053;
	Tue, 22 Dec 2026 06:32:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADF8F10E163
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 06:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797921068; x=1829457068;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=U4iCCkMLMyA5Lg3RmnzRmbburi/J2Prah5hVwTj2d7Q=;
 b=DrzQ1mzb0+L6PDO9HHGAmVcpe1Nu+vj8NYU0HP934XHnxXXZTRbs8CFZ
 qBBP8i89jkJEHqMdqXyNIi98RCNQDxQiMTluO1A0aONF3VYLXeLFg4VEc
 NxrU8Ky/uL26Bp48IUl7OkQ0Fh2rox7f598HSsti4fT2sPwLmLX9MMsrf
 NbasIICA4UNFfWM0lT5NUHtIX3hMCUXWTaBLwDgoTCnixnowf29Evpar2
 WRUbxBtuKPIqUl4Q7TlzjGWZa9k5VtJmpWn/VHLp71kxaOJoEjCc+y/WK
 CtZX9K+o1wtZmyweytAH56/xSdU+ycWQ1N9diUMhucVTGXTJv4JcjJg0o g==;
X-CSE-ConnectionGUID: qD8Bwvh3RxefeMDdRlFp9Q==
X-CSE-MsgGUID: HQFAE8CLT7SF1E/liH8FOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6907052"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6907052"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:31:07 -0800
X-CSE-ConnectionGUID: 9S2Zt+SlSFSQ2/p30D3uaA==
X-CSE-MsgGUID: 0h/ZDq+6S424t/fnfK1NIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18679092"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:31:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:31:06 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:31:06 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.35) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:31:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nOhTlyyqESSHIRKkVFxoMKPswKSrcmcXT3Hun525qizFkWyTPVdCcPnK4qxFcjDy7DhBjKN/1y9JKa/wFupTOe5djGe5Ai0P2zFBhIWIHLV4Vhq2mMBjpHnZOAWRD1P+eG5Gnzw0CLe/qxU/0UY32+ZI7Swrzh8p4lMfLO0X/UQ7ES7oZ4g/OXClXRSi6mef8FcfKUACK3qc5j/4yTHcJ4DseI9Rfjhf9TJt49CDhzcsCKOULsyvWkjJLQYLiKOdvuZ61eezshkxvX5Scp2sHz3NRJhvjevscPvJ2kPNteFHOD61B1C57tjDeLGXFZJJOXA7uKokUi/r2nN3ZyQlYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U4iCCkMLMyA5Lg3RmnzRmbburi/J2Prah5hVwTj2d7Q=;
 b=hLK0wOLS59p2o4Wa0EZdzKvGzquCXoNHFQnID34EXiaDK22bZZpRHeIQZhztmGL7RACSmWmzgJ1TwL2OogtxUwFrQ2mm2nV2F4iCviwsf9C9bUf7gepmqzq4UFK0+90NAlqYHnTbMnUMq8y63hhDt3GP/JBfjkQPnJjfD6gCvim9l7ZMhrAaO7guv+8cNxonmqH/XSidXdZudivbQ8E3e15wIPvmA/YdOJNpwP56onHJv3nDPCOf5WXiT08ESGneP9ipE5tK72al8N8kGbc0T/5ERkanhvbDxSjZhPVYgsEFhsPV5Q8xcKvGyvKtKv69OCkPn/5UcAvw91GWAYTH8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB5325.namprd11.prod.outlook.com (2603:10b6:5:390::19)
 by EAYPR11MB9969.namprd11.prod.outlook.com (2603:10b6:303:2d7::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:31:02 +0000
Received: from DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0]) by DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0%5]) with mapi id 15.21.0709.015; Tue, 22 Dec 2026
 06:31:02 +0000
From: "B, Jeevan" <jeevan.b@intel.com>
To: Mark Yacoub <markyacoub@google.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>
CC: "bbrotherton@google.com" <bbrotherton@google.com>, "Naladala, Ramanaidu"
 <ramanaidu.naladala@intel.com>, =?utf-8?B?VmlsbGUgU3lyasOkbMOk?=
 <ville.syrjala@linux.intel.com>
Subject: RE: [PATCH i-g-t v2 1/2] tests/kms_vrr: Pass PCI device ID to
 intel_display_ver()
Thread-Topic: [PATCH i-g-t v2 1/2] tests/kms_vrr: Pass PCI device ID to
 intel_display_ver()
Thread-Index: AQHdj3eEYklhueDlN0+tu+e5TTMaLbdonPIQ
Date: Tue, 22 Dec 2026 06:31:02 +0000
Message-ID: <DM4PR11MB532520B6ECEB3F689FFCB0C49058A@DM4PR11MB5325.namprd11.prod.outlook.com>
References: <20261219051159.3731424-1-markyacoub@google.com>
 <20261219051159.3731424-2-markyacoub@google.com>
In-Reply-To: <20261219051159.3731424-2-markyacoub@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB5325:EE_|EAYPR11MB9969:EE_
x-ms-office365-filtering-correlation-id: c16930af-110c-4cd3-1eef-08df5ff5262e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|38070700021|22082099003|18002099003|10067099003|3023799007|261021123027099003|261021121427099003|261022075727099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|261022113327099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: aVj4MYZ3ziP9WXfguZParjph6JN7M17uT+pk+VnE+v4v40msTpOKow5PPDy7PpuAQswUBwd45jJ7lmt8neKqSWJHxh8VjbT41KXqOo9XFV7J2cP6kebE5zVDHFXFXeqRf6/lltF45KGEAo3QSLSflzUm45fX8U2E6dMTgsSW+pta+Ji6GZPCJ5pvBZwgaZqavpQrRHeyTzsD85ouHSIHsOodXpFGid/m6TLhy3gDTRePLe/zTrWKp7Za3seFGVe4hfFM0MeRUpge57IH+IfpPbz1ieT7FQGMVcMKlvXtafJ2btDWXR1kxyLJtFLUfdo0YpNhS894mSEap+gcWe4QTZtspgGZMFiUndh+36UPCO132W3ptqwKf5pDmMzbggS6qcaCCCeiQZvOWx7ySwyvpSMDdxTnjOEXTPivoMHpvDxYWgCyDcvpK9i8goaLnQIEvDMcC938XXLNLODBAN9eM2Di3L9eQzKyNFrwS60EFgRgJO8sM/DjJ7+3ZnmsHsGif8DGzgj9EIK1H3lRict3QKYpZvU1YZyagQeHO7fNqm14qxpd+alcAiZ0nig0cResVzGrB0PEWSq486Y5o6jEb32J0cEfOprSNr3x6U8+7rQ4f7rZ8IQliney9+2A9NqIBrm0j3UcuqUgOQROx11dLFbjGRhNMVrECQrhtwlQ/kXB28gHUyugTpM8SV+48NOUuPl0pTSbYcz32UB6oumbYFUZ379XM290S44n8x7/lvM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5325.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(3023799007)(261021123027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022113327099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VC9VeTNkTHoyRGE3SkZJUXplOURyRmN4N2tKeU44NkpIYVJycnZPZUlGcmZH?=
 =?utf-8?B?NFRUNTRxSXhOOEtUQmczK0JRbGNmK0hmMFJiRGZTSUgybFBGUHhVSEpDamFK?=
 =?utf-8?B?a09EVURqaEpLaDdLYVdNZGRscG9qY0lmSzJJV0NUbVRVeUh0Y3ZFb1RoRVZh?=
 =?utf-8?B?bldoaE1ZbEFVNmJlTDkwSDBCUHNIc0dyYitxYjZHbmFmc3VtUE5IUXdWaTVa?=
 =?utf-8?B?NUJxVnV2Yy9WekpONmxKM2RyYkF6YlVZbXRLRENpMVcwYm5JVzdZdHN1Rmxa?=
 =?utf-8?B?SFkxQ0diNlMyT0toUytyNjJEVW4yNUlFNm5SaTJwMGlXV0grVGZNcWY0RHZx?=
 =?utf-8?B?UUtyWEJyWUdmak1VTzRmbDkvYktlSkVvMGxWTXdFQXB1S3VnRG16L1NPVE1v?=
 =?utf-8?B?cjc2cnU4UGFYZWR4M3hMNElnY1l2dVFXR2owelJ2Z3Z1ZDE2S09tQUZ2a0Ux?=
 =?utf-8?B?dURnVTE1OUVMTDRScmwrRndkVThzN3ZWSXhscVkxSTFGMWEvdzZNS1dNdFFD?=
 =?utf-8?B?bzF5Q3JKQ3BuNVhDT0dHaFRFMnJXSmJCUmI4bHltWndWdHc2dUtPT3l4QWt3?=
 =?utf-8?B?U0h4cUdpUnZYZUFmTm9INERTN3QwbVg3bzNyNUxUUC9CRmY1OUxzSTRNRGdM?=
 =?utf-8?B?aXpYTjlJenhqbkVuWGtBT1JnUGpkcEx0eEMwajMyWjU4emtSc1BVRjdlL3dR?=
 =?utf-8?B?bUJGbTJoR1RRMXR5akJrR0o5ZlNlL1RhOENCN2RZSWtOQ21UOWdrbTlwRGJy?=
 =?utf-8?B?enlTOGc0d2M5MHVMbThxWDQ0MGhkamNIT0M0bnRES01DK2pKWTA5bStXajFa?=
 =?utf-8?B?Z3NmQXdOdlNaVmNvOFpVL2FSUnEwZjA5ZEt0ZlMrMWVpbVRVRUhTaC91MTNP?=
 =?utf-8?B?M3pPSzhHRklZQk5WTFJqMjBlRGxRNEJLZUdLU0ZGbm5RT1BSamRGd0xEa1FR?=
 =?utf-8?B?Wk0rc1h6alFDMVBGMU5XS2hHcVZ0MW9OY0luT2J3aXdSM1llbVdkb254Z2ZB?=
 =?utf-8?B?aVNWSVhRUWMxbk5ZamxpSmNZSkdLK2EwNDkzNWcvc2NJeEtCbjdiOTYvS0tJ?=
 =?utf-8?B?enhrNitwenkyQzJCeGQwWjJuc0ZGcjN4OUJEOW5qTHE1Ty9mOXlSK2psSEVh?=
 =?utf-8?B?R01hRlNhSEduenB2MGl3ZW5rUXhjMS9xY0xaeHhob25IZ3UvcUVldzJPUVZR?=
 =?utf-8?B?OHVBbjZ3QS9oSzdpeEN6a2kxUk5MaVJySHlqeWNMU0k1WDYwT0JGNFNkNEN4?=
 =?utf-8?B?SWxsWi84OXd4SktiRThPSnZmOXoxRDZIRmRUTzh0Rkl3ZUhzM09jZlVCOUJ2?=
 =?utf-8?B?ci9PY2NNR0pPQmJkcGcvNzMwSkhLZFV2VHhvczcrQkN1TE5odlE1YTFBQkFx?=
 =?utf-8?B?QVJJWnoyRTJDOGJUOHYraGVlWFRDUkhyTWxQdGxxbjdQZXdPSzhPQlhJZVRm?=
 =?utf-8?B?T1pCTGV2eG14R3VDdXJIQ3dIaWZFZEZZdnVWc0ZhYzVFaTlBMTFFQk80SThV?=
 =?utf-8?B?RUNmRXdveWgwYzBUeGVKMU4vcHV3ZUttQjJReWNsNW9lUVV3ZFdBZld1VDEv?=
 =?utf-8?B?b0E1NUFDMk5DM0g2Y2I0Sm1ubUFTOTU2MC9saUVobTZZam1kTUdPVjZ5Rkkr?=
 =?utf-8?B?RDNqeUJsbW9SZGxmdXVQZFIrdHJYSWRQOFBTR2g0QlUyRFdLK2FxV1o3Z2Nh?=
 =?utf-8?B?T1VNVStqbHRVZSt3Q1RTb1F6R2N1bnlVSmpwMEs1N251alVUalBmZllWNWJ4?=
 =?utf-8?B?Z1RHVW5WWU5IU2VoNjJiRExEK1QyQktsSWo0dUdDNUNqM1ZFN3VFYnZxTU5Z?=
 =?utf-8?B?cjlrVmY2VUpsSTRXRWFuWlU1TytlRm9DQ0U0WmlhNElNMmxMN0RKWmJ6c2sz?=
 =?utf-8?B?d0VWK3RwdXp2S2VSa3dsUW1rWmd0NDRydm1NYWk2ai9Wd3NGR2I3QzB1YzNO?=
 =?utf-8?B?Y1JuU2tVejkzcDRSS3ZMUjBXRGtuL2ZGdXdRaE8ySTNwYk1maDhWMVJjcTJP?=
 =?utf-8?B?RjZ0NjU4SHF3SEc2eEhLSzhXc3FTQzBOZ3hzSlpnYlljMFRWNjR2RERmc29j?=
 =?utf-8?B?b0RXalZCNUFlZG01cSt3ZEszWTlMWG9iOE1QWUljSUNVTm83eGQrcWVDU2xG?=
 =?utf-8?B?L00yTG1PczVMaTZvYnB5LzRuNTM3WnBDTHdtTHNWQ1M3QVd5MW5zbDNlc2JI?=
 =?utf-8?B?NENSNWFDSjgwZFp1ZmNjKzlEbFAzSTJiTGdaaksrNWRBWmk2MEFDT005S05i?=
 =?utf-8?B?U0VBSGk5cTMvbnRoQ1hTWGRXRWtsYWg5dktOeFhJd0Nvd056Y3lBekUrVUlO?=
 =?utf-8?Q?abNdD/jOJfkTdLaUB8?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MViddRzpAUJv7+lfhi1bq0q4KRx/DJWNmH2TCnMif0fwtMI0mAhK1VBFBs1+uZlSzy0qUzqpeyKYPW3ohJdRruNl2rfHN2Dbcvh+jFVKdFkscBbSTh2tCZPZx6fqg4W3zm5B6U8OKB6v8PwkgjDim7RVpozfR0KeEBTtNAvbkW1F4ptOqEI+fW350Q8MLh5g/zlbqpHJnAcSP8hjQN3TiP0TyRaQ9bmmS6pOMqDvXPETDGeWYi2ofWgcv8IyqPHwvM1IYvw1IngIl6lSYax3BvFjwktFdb2drWA9zdnqIeYYf+VPRP72I291UxWWSr+gSUFD5dBnQPqNbAtRyXickA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5325.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c16930af-110c-4cd3-1eef-08df5ff5262e
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:31:02.1578 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uGhE7bF/8HpopEYve9isFEgsoIXm5ecL+hIWAyOaKaWxlX2xQWOzJd6Xb4a8xZ6HBee5CXW1ElXrrrbvHslltg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB9969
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

TEdUTS4NCg0KUmV2aWV3ZWQtYnk6IEplZXZhbiBCIDxqZWV2YW4uYkBpbnRlbC5jb20+DQoNCj4g
LS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTWFyayBZYWNvdWIgPG1hcmt5YWNv
dWJAZ29vZ2xlLmNvbT4NCj4gU2VudDogU2F0dXJkYXksIERlY2VtYmVyIDE5LCAyMDI2IDEwOjQy
IEFNDQo+IFRvOiBpZ3QtZGV2QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogYmJyb3RoZXJ0
b25AZ29vZ2xlLmNvbTsgTWFyayBZYWNvdWIgPG1hcmt5YWNvdWJAZ29vZ2xlLmNvbT47DQo+IE5h
bGFkYWxhLCBSYW1hbmFpZHUgPHJhbWFuYWlkdS5uYWxhZGFsYUBpbnRlbC5jb20+OyBCLCBKZWV2
YW4NCj4gPGplZXZhbi5iQGludGVsLmNvbT47IFZpbGxlIFN5cmrDpGzDpCA8dmlsbGUuc3lyamFs
YUBsaW51eC5pbnRlbC5jb20+DQo+IFN1YmplY3Q6IFtQQVRDSCBpLWctdCB2MiAxLzJdIHRlc3Rz
L2ttc192cnI6IFBhc3MgUENJIGRldmljZSBJRCB0bw0KPiBpbnRlbF9kaXNwbGF5X3ZlcigpDQo+
IA0KPiBjb25maWdfY29uc3RyYWludCgpIHBhc3NlcyBkYXRhLT5kcm1fZmQgZGlyZWN0bHkgdG8g
aW50ZWxfZGlzcGxheV92ZXIoKSBpbnN0ZWFkDQo+IG9mIGxvb2tpbmcgdXAgdGhlIFBDSSBkZXZp
Y2UgSUQgd2l0aCBpbnRlbF9nZXRfZHJtX2RldmlkKCkuDQo+IEJlY2F1c2UgYSBmaWxlIGRlc2Ny
aXB0b3IgZG9lcyBub3QgbWF0Y2ggYW55IEludGVsIFBDSSBJRCwNCj4gaW50ZWxfZGlzcGxheV92
ZXIoKSByZXR1cm5zIC0xdSAoPj0gMjApLCBzbyBjb25maWdfY29uc3RyYWludCgpIHJlamVjdHMg
ZXZlcnkNCj4gb3V0cHV0IGZvciB0aGUgc2VhbWxlc3MgVlJSIGFuZCBEUlJTIHN1YnRlc3RzIG9u
IGV2ZXJ5IHBsYXRmb3JtLCBpbmNsdWRpbmcNCj4gcHJlLUxOTCBJbnRlbCBkZXZpY2VzLg0KPiAN
Cj4gR3VhcmQgdGhlIGNoZWNrIHdpdGggaXNfaW50ZWxfZGV2aWNlKCkgYW5kIHBhc3MNCj4gaW50
ZWxfZ2V0X2RybV9kZXZpZChkYXRhLT5kcm1fZmQpIHRvIGludGVsX2Rpc3BsYXlfdmVyKCkuDQo+
IA0KPiBGaXhlczogNzM0ZWU1Mjk3ODQyICgidGVzdHMva21zX3ZycjogU2tpcCBEUlJTLXJlbGF0
ZWQgdGVzdHMgb24gTE5MIGFuZA0KPiBuZXdlciBwbGF0Zm9ybXMiKQ0KPiBDYzogTmFsYWRhbGEg
UmFtYW5haWR1IDxyYW1hbmFpZHUubmFsYWRhbGFAaW50ZWwuY29tPg0KPiBDYzogSmVldmFuIEIg
PGplZXZhbi5iQGludGVsLmNvbT4NCj4gQ2M6IFZpbGxlIFN5cmrDpGzDpCA8dmlsbGUuc3lyamFs
YUBsaW51eC5pbnRlbC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IE1hcmsgWWFjb3ViIDxtYXJreWFj
b3ViQGdvb2dsZS5jb20+DQo+IFJldmlld2VkLWJ5OiBCcmV0dCBCcm90aGVydG9uIDxiYnJvdGhl
cnRvbkBnb29nbGUuY29tPg0KPiAtLS0NCj4gIHRlc3RzL2ttc192cnIuYyB8IDMgKystDQo+ICAx
IGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZm
IC0tZ2l0IGEvdGVzdHMva21zX3Zyci5jIGIvdGVzdHMva21zX3Zyci5jIGluZGV4IDVjOGI5NWQx
Zi4uZWI1ZWIzMDJkDQo+IDEwMDY0NA0KPiAtLS0gYS90ZXN0cy9rbXNfdnJyLmMNCj4gKysrIGIv
dGVzdHMva21zX3Zyci5jDQo+IEBAIC0xMzU4LDcgKzEzNTgsOCBAQCBzdGF0aWMgYm9vbCBjb25m
aWdfY29uc3RyYWludChkYXRhX3QgKmRhdGEsDQo+IGlndF9vdXRwdXRfdCAqb3V0cHV0LCB1aW50
MzJfdCBmbGFncw0KPiAgCX0NCj4gDQo+ICAJaWYgKChmbGFncyAmIChURVNUX1NFQU1MRVNTX1ZS
UiB8IFRFU1RfU0VBTUxFU1NfRFJSUykpICYmDQo+IC0JICAgIChpbnRlbF9kaXNwbGF5X3Zlcihk
YXRhLT5kcm1fZmQpID49IDIwKSkgew0KPiArCSAgICBpc19pbnRlbF9kZXZpY2UoZGF0YS0+ZHJt
X2ZkKSAmJg0KPiArCSAgICBpbnRlbF9kaXNwbGF5X3ZlcihpbnRlbF9nZXRfZHJtX2RldmlkKGRh
dGEtPmRybV9mZCkpID49IDIwKSB7DQo+ICAJCWlndF9pbmZvKCJEUlJTIGlzIG5vdCBzdXBwb3J0
ZWQgb24gTE5MIGFuZCBuZXdlcg0KPiBwbGF0Zm9ybXNcbiIpOw0KPiAgCQlyZXR1cm4gZmFsc2U7
DQo+ICAJfQ0KPiAtLQ0KPiAyLjk4LjAucmMyLjMwNy5nMjQ0YjU2ZGJhOC1nb29nDQoNCg==
