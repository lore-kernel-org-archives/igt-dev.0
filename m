Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE94606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 04:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wi3Xn4bA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65EE210E032;
	Tue, 29 Dec 2026 04:29:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D363610E032
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 04:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798518513; x=1830054513;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=O/O2pJ3fUZY6Iv90cCpGGlFcpIwQ2I08o41Nm80U70c=;
 b=Wi3Xn4bA2t/kRdjoWLZH0Xicn3a6//pVDvmcq0F78qjth+TddgfR4KXZ
 2dZqMMwUIgX5WE2nbqJ64Gd+r0oWeEUe/uDN2lwqfTvgPlv4lTqK2nE6l
 dXSh/NtdI1n5GE6enF8PF5GQ+CnSlqCu+H6ZDCwRVoU7D0S0XqtvsHEJW
 cWFVJFjEhtjC8sThQkqCAm1yLliWUevV6mstRzPatySs5yylYle3GcLIU
 QwI6tuxyiVj409HAjvbL2nriwMjafmzJRyvvZ7aR+h+ttwq15GafuotmH
 CF+LqKmSPe5S8GXZhRWWvlbQU+5LOAsiaohBUA+cNXU9Ju2CbyhseZlZU g==;
X-CSE-ConnectionGUID: BN8cLTr+RymZtXX7V2Wjvw==
X-CSE-MsgGUID: RXMXB2elTNiJs2ZbksSejw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7471036"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7471036"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 20:28:33 -0800
X-CSE-ConnectionGUID: 3ujy/4bkQ0u50QmKF32W9w==
X-CSE-MsgGUID: x8thfRbtTNa0mAzjBvujgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20238910"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 20:28:33 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 20:28:32 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 20:28:32 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.22) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 20:28:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q0f3LOVPPf/jqyEGniYQSm6nXKYzC9jZgHuYKn4zC0hbpsE7z9ggEWtvmIN05BdUVNjk9KPLftTJKqCKuF0g3f7oXJ1anU1Cl9i7HhsFu8WfEMi7hD++tAJkGSbsR7hE99bqmPE/vaw0d0OpKR/nI4E5J9qweoRl0f7fG/ukFP+wndJDf/wqSoIslMGFtKLTP9OYrjVB3c0bHathUvx+a6yaKPz510l8LTEU85Wc59TgVDCqGpeW8UDpwDYKitzGkvkobOMsC2yxpyxOVwu8GwLLrdGAemOkNTtmKh4WoHYFcMF9uXJn92GfsyR9FP5ZJIU8/olACf8FpggT3PNvqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O/O2pJ3fUZY6Iv90cCpGGlFcpIwQ2I08o41Nm80U70c=;
 b=YjEDMlL43zm7srI/ewJmD+TeVsxeeDsrVN52ywyTnkLVWQa/cS1km7heg5yG37N+ChCD97pB92s+I0ZQVj0IgdW8NMonr0NujKCXiW1Pb2KmhlREkasw9HP5/cRRZqg/BBNhGaVw4IJgSXtXPcQHsO7+g1gqAz4NTT2fbF0crB7DzG2g82qjsSse5pP1U+ModxiPiJwoKcHcM9Kvm8OB+UkfLTqhv1z4NPOxyKhO5WzUZpHyyuomBpOStrr7YVCXxJBYWV9W/01ncZjmlJlTb7J/G5ucM1F2Qclj8pRj93Cc8g3qjO6Hh3/GxacuY8iAWNOfEJBHH289qk+cOE3Ybg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB8434.namprd11.prod.outlook.com (2603:10b6:610:176::19)
 by DS0PR11MB7189.namprd11.prod.outlook.com (2603:10b6:8:137::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:28:25 +0000
Received: from CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc]) by CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc%7]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 04:28:25 +0000
From: "Dandamudi, Priyanka" <priyanka.dandamudi@intel.com>
To: "Kempczynski, Zbigniew" <zbigniew.kempczynski@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: "Kempczynski, Zbigniew" <zbigniew.kempczynski@intel.com>, "Laguna, Lukasz"
 <lukasz.laguna@intel.com>
Subject: RE: [PATCH i-g-t] tools/intel_reg: Dead code removal
Thread-Topic: [PATCH i-g-t] tools/intel_reg: Dead code removal
Thread-Index: AQHdg2nW907zzMHAMUCdxqF2z8RJGrdzkxEA
Date: Tue, 29 Dec 2026 04:28:25 +0000
Message-ID: <CH3PR11MB8434430B24AA4A82D9E8ACBA8D21A@CH3PR11MB8434.namprd11.prod.outlook.com>
References: <20261203210204.1530249-2-zbigniew.kempczynski@intel.com>
In-Reply-To: <20261203210204.1530249-2-zbigniew.kempczynski@intel.com>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB8434:EE_|DS0PR11MB7189:EE_
x-ms-office365-filtering-correlation-id: 32ccfa35-3781-4d60-3954-08df65642df6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|56012099006|6133799003|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: u83lDRQJWeNiJKII2AfvCGW57CU2pY/FLj7No38VrFjnnbUF1z4rcWwN6UjNpuwDcz2wNd0TIcv1HwJmOr5leJ5fL7xAHA4GvdKObu2b8X7bxVcuWJzVH077D5OJ6AKP8ecoSsA8w+yV287OhWGRWkLunwffuE1Xaw/zy/5AzwXPQfDymyFQUARuyTh3OA7M2mVBZ0YWyhCHewaqzoIq7M+rZy5N9RCt9DbNIOgu/9nyomuJT2vmX0tAvPiafrQ2mO2KQDGsPtdz6sylXqvREvJqs+/QZBbw9EZzIKv93kwadIENPByK4VnHQYLJwGQLlEkpssXAtYEWd/pbCTwhvxu0AUqpfWPnLDoDRvm88fEACdNEmo9cwuZIgfk8D6JJyBiBJqTmzo+vX1IV7Ixs1fWxJKeGiDGWL3Uz87N1GRd7fzgu3a727L5IsB4WeaPGrGs9dz7i2iI6gCrjmgdLu0GJjIVMHZVU4/O0Qx8N5qkVW3iVmLjkak1HkRwtDkVaV7W3vMfbKXPqVFhd79DdFWMu2JtF8Ht4O6GUAC+GM9UI8KMUSIaSSdgGjq1gsLZcyZLxhQN6l/JpHEOsV2Vpvw2fzZ3Gw209GMXPsSR5LqsAjqZkOKIToGopnFOkCu41ZpHR6kG1WyUZNhBjUJYCLykt4Hj3keyG1Ingk2GgEhxivKn2+ehHfE6bIZ3jhaONlXA/Kf0id/y6xmU1BRbvH3vkRXRfGGLMMVd9TG6vYmw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8434.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cS9lYmJBN1pWRGc1ZS9SWjdpaWk0T2QxOHY0ZlB3WFRCR1dEUkNBa24zMnR2?=
 =?utf-8?B?KzF3MzdSVyszZURYNFBFbVdwOWk3Rys2K0NSWmhObWk5K3pHYXBCTzFPR1FO?=
 =?utf-8?B?NnJQZHRJYUhEd29lbVZmSC9zMVVTNS9ic1lJYmRXbGdqOWRGSlBMNEFUK1FJ?=
 =?utf-8?B?VkhQSnhZOFJucHNXKzVaSDNLamMzL3Nua3JHOFdNcmVYdVR3SE8wY2VLNnVy?=
 =?utf-8?B?MDFXSXNtODg3ckx5WHcxdUswUk1uZXpVbGRDUjE5VTNNbUhjT1BGQmlWcXRL?=
 =?utf-8?B?ZzhKVWJya3hIK1JFQ2xMVExZWXR1Ujk3N3pXT1B1QVpzemppbmJtOVhzRDBS?=
 =?utf-8?B?YVIzRkdsZjU0QkFVK3ZBNGlIajZYUDY1Rkx2bDNGTUJ0WmlkQTZJOWZZcW5k?=
 =?utf-8?B?NC9DMTJiN0p3MlpFR3JJc09BdGpQQkZmSEQ5V0Z0T2lQQ2hDNnQrS3RRZWQ2?=
 =?utf-8?B?emFLOEp5R2NsTGZlZXRKaEN2bXlRZXFpck5wcHJKMlN2VUV1K1ZxdisvZUlx?=
 =?utf-8?B?QnB5QVZNTkphdk4yTXZBTmRDSk40ekQ3VlpGc2JRaE5lQldZS3BBU2J1L0tz?=
 =?utf-8?B?N2RFdVU4L013cHpFQzBpeHNEdEVmbjE3MElFbzg0YW5XWGIrT05HQzFtb2pU?=
 =?utf-8?B?UWtZMGFrZUJtSlBBejF5bWF0b0U0UHhxdkUxMmlmZ1NHYnp1Vm1CNnFpY3ZI?=
 =?utf-8?B?S2NYSy9qOGplakhuWEkrT3lqKzI5S3IxYTVNc0pGNXFVUkJQLzQxUUYxejJI?=
 =?utf-8?B?UjBaTzZ2cHVtREN1Sll5UkpQZGg1eC9hZGN6dWpQaFFoSHA2ZUh5UU5uOWpO?=
 =?utf-8?B?K3B4dVFzSE9ZU0VnaHd3eFBYTDJOMjZZaXkrT2F2d0dCeFVieU9Camowak9B?=
 =?utf-8?B?aVEyTEFOQUY1ZWJlRXVFYU9UL1RXMEJleSt6cVBreUdMa1A0K0NlQ2x1YVFu?=
 =?utf-8?B?T0hTSUFMbmM0eCt3UURsVXZXd0lGb3oxSE52QlhmWW9Rc01HMnpvek0zLzVS?=
 =?utf-8?B?VUwzc2dWdjJMR0JXbjRrZDRMdEFEQTNFVExUUnJ2ZURNM2dzR2NTNTJNTHYz?=
 =?utf-8?B?a2dseTZRNjVmbDdUSGV0THpQNnVBaGxJYkFMVUFldTJUaGpEWHd2dFhrc1FD?=
 =?utf-8?B?NTlyMjd3NlN0bWxLNm84VjZpWUN0NUJJTjlsb3B0OG5iWVRsNFp0WkZNdmtn?=
 =?utf-8?B?OVpqUndaVnMzUmszZGY0dlZkKyt2MHlqdkY4UzRQZ0pncitPRWU5bGRmWkN6?=
 =?utf-8?B?TzdOaHlQUlRvZFZmVW9jK3JDdXMzejZ6WXo1TU9vSXlOL0V0aEIySzM0S0FQ?=
 =?utf-8?B?d1hhbzhRcWFtSzJGZnpJdmcxUTdQT2VQTWFCbStqaWdYb2dTVk9YeDVSbS9R?=
 =?utf-8?B?N29uWXZpbnpVVDhGUGphSHU0emJ6OXZoeUE2aDNNK1RnLzYxS092Si9TNXVo?=
 =?utf-8?B?YXJiQ0FxTmlIVUNUaCtvNjhKN292RlBWWW1wQlhDMzdFS091K1o0dzV6NnVL?=
 =?utf-8?B?SVkrY3FwUFp4Y3JlWGh6aDQ2Q0pUT0dhR3dSRkg1cjlVYURpeVZtczM0V0JW?=
 =?utf-8?B?MGZCM3M5eTdQNk1ubDdWOU5PcTNQWmsvK2Job29OSXg0NW9JNUtkVWFtUzVP?=
 =?utf-8?B?WW5KNXNBcnh2aWhGb3g0WU9yRldKdTAyVGdVT2RyUFNoVDBKbndJWkU4N3Ix?=
 =?utf-8?B?bmpQbXh0b2lGRFV5a2dwV1Y1UW9MNE1zYmh6Sy9WSDZkRGFkUEdpU0lmT0RR?=
 =?utf-8?B?a0ZmdXkyN3FITHozWkp3WDVWVkFTMDNEL2R1R25nemhYY3A4V0lSclNRRktQ?=
 =?utf-8?B?Wmp1dUk5U3FKOExqWUMyaFhRbHdBWm5lK0g3ckRSL3NpMVlLc0NqdXp2Qi95?=
 =?utf-8?B?cUM5QVZkWjltZmFrdytMcjdEQTFpWE9vSHYySHZZTHNRakhHSVZaeFZTTHgw?=
 =?utf-8?B?TU1FZG1nNFJ0aFpMNHVuWXppUWpCWmo3SkFYTi9PL2haNnQ1cnpRckU3NVRI?=
 =?utf-8?B?aEw2RlBPckZsSEpvWVV1OTJ5OFp4Q0dHTVIzN1Jsb1k4RE0xRENFbkx0N05I?=
 =?utf-8?B?V1VnYjNBN2c4bnBpSHlmOFI3azJFcXNNY3VCam1kTmE0bHdJU1BQVlNYMTFL?=
 =?utf-8?B?L25BandpRllSeUo3TlJPek9DK3NSZFF2SGZVWXVDbktTREJDcHlUekpnK05I?=
 =?utf-8?B?QldOVjBVMzMxMnNYakZxMmJ3eWpaemhiazR6NWt6Ukpkb1NubjV0dFlvd0R1?=
 =?utf-8?B?K0NrYVkyNnoyNWIycWNSOXQvbG5zNVFNTTB1V1RkOE1HbHBwTWthVWlCS01F?=
 =?utf-8?B?d2xxRW5tbmswSktDcUNIdFVVNkV1MnBSTzNKMFl4YjFBUzkwU0p4UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hPN9ORvDCmIqloA84oZKiB1XW1nrj1xdRlyvc2uK14GfDQjXWzIUCIe3GMANLbplY7BAhI7Ye69ZP3chCYyhznbnprQrT7evl0IWFfDzibIOuqficqsfhMsAsftS1VqTnbsddgGGxk9FJWKPvFntCHeYeDN22t75qdrW0taQEDAN4QM+X05glHQcUNGg60t1iSrdtxQVI5IApABTKl43CNvNswwjt5fUAez4BFUDRzmxQcXtTASMC0sJNvKsbQThNRKoLYZvK+jHbrVV4RJTTbYh3qZlo+BuCTMyJh86l2Y6M3JiHhIxJJlMxjuWzlGiotaf0xK6W8QTM0qlumjU5A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8434.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32ccfa35-3781-4d60-3954-08df65642df6
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 04:28:25.1118 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MUPushy271jlXtH+HvkjyL/aLLLERD4BdFby8hbLiOI5vIYb3vq+swo7r8ya3oDAWAERbKZdhFywmUZ5AQMzvB0asQMeqNGK2iftKFr6E3c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7189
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogaWd0LWRldiA8aWd0LWRl
di1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmIE9mIFpiaWduaWV3DQo+
IEtlbXBjennFhHNraQ0KPiBTZW50OiAwNCBEZWNlbWJlciAyMDI2IDAyOjMyDQo+IFRvOiBpZ3Qt
ZGV2QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogS2VtcGN6eW5za2ksIFpiaWduaWV3IDx6
Ymlnbmlldy5rZW1wY3p5bnNraUBpbnRlbC5jb20+OyBMYWd1bmEsIEx1a2Fzeg0KPiA8bHVrYXN6
LmxhZ3VuYUBpbnRlbC5jb20+DQo+IFN1YmplY3Q6IFtQQVRDSCBpLWctdF0gdG9vbHMvaW50ZWxf
cmVnOiBEZWFkIGNvZGUgcmVtb3ZhbA0KPiANCj4gTGlrZWx5IHRoZXJlIHdhcyBzb21lIG92ZXJs
b29rIGR1cmluZyByZXZpZXcgcHJvY2VzcyBidXQgZXhlY3V0aW5nIGRldmljZSBzY2FuDQo+IGlz
IHVubmVjZXNzYXJ5IHdoZW4gdXNpbmcgcGNpYWNjZXNzIGxpYnJhcnkuDQo+IA0KPiBSZW1vdmUg
aWd0X2RldmljZXNfc2NhbigpIGFuZCBpZ3RfZGV2aWNlc19mcmVlKCkgYXMgdGhleSBhcmUgbm90
IG5lZWRlZCB0byBjYWxsDQo+IHBjaWFjY2VzcyBmdW5jdGlvbnMuDQo+IA0KPiBDYzogxYF1a2Fz
eiDFgWFndW5hIDxsdWthc3oubGFndW5hQGludGVsLmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogWmJp
Z25pZXcgS2VtcGN6ecWEc2tpIDx6Ymlnbmlldy5rZW1wY3p5bnNraUBpbnRlbC5jb20+DQo+IC0t
LQ0KPiAgdG9vbHMvaW50ZWxfcmVnLmMgfCAyIC0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBkZWxl
dGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS90b29scy9pbnRlbF9yZWcuYyBiL3Rvb2xzL2lu
dGVsX3JlZy5jIGluZGV4IDQ5YWZlOTFjMDgwLi5hYTgxYmM4MTYxZQ0KPiAxMDA2NDQNCj4gLS0t
IGEvdG9vbHMvaW50ZWxfcmVnLmMNCj4gKysrIGIvdG9vbHMvaW50ZWxfcmVnLmMNCj4gQEAgLTEy
MjAsMTAgKzEyMjAsOCBAQCBzdGF0aWMgYm9vbCBmaW5kX2Rldl9mcm9tX3Nsb3Qoc3RydWN0IHBj
aV9kZXZpY2UNCj4gKipwY2lfZGV2LCBjaGFyICpvcHRfc2xvdCkNCj4gIAkJcmV0dXJuIGZhbHNl
Ow0KPiAgCX0NCj4gDQo+IC0JaWd0X2RldmljZXNfc2NhbigpOw0KI2luY2x1ZGUgImlndF9kZXZp
Y2Vfc2Nhbi5oIiB3aWxsIG5vdCBiZSB1c2VmdWwgaWYgdGhlc2UgdHdvIGFyZSByZW1vdmVkLCBJ
IHRoaW5rIHRoaXMgY291bGQgYWxzbyBiZSByZW1vdmVkLg0KDQo+ICAJKnBjaV9kZXYgPSBwY2lf
ZGV2aWNlX2ZpbmRfYnlfc2xvdChiZGYuZG9tYWluLCBiZGYuYnVzLCBiZGYuZGV2LA0KPiBiZGYu
ZnVuYyk7DQo+ICAJcmV0ID0gaXNfaW50ZWxfY2FyZF92YWxpZCgqcGNpX2Rldik7DQo+IC0JaWd0
X2RldmljZXNfZnJlZSgpOw0KPiANCj4gIAlpZiAoIXJldCkNCj4gIAkJZnByaW50ZihzdGRlcnIs
ICJDYW5ub3QgZmluZCBQQ0kgY2FyZCBnaXZlbiBieSBzbG90ICclcydcbiIsDQo+IG9wdF9zbG90
KTsNCj4gLS0NCj4gMi40My4wDQoNCg==
