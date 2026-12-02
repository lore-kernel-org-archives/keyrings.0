Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214723;
	b=mUbcee4f2WOuJgtP22mj1WfmHebc+hBqZWDs6hPX8QAmPkpka1kUBi91KG61CY6/Lq1L
	 aVJNyhA9BIc40pM4FgMFL6gfgMjkyQz6Ic8c6a1vljYX7YvX8xZYAv/DpJB9IL9Y2B1xj
	 Y+Qoo1Sy7FqsDW/UoD6bBRp42UuEDYBJnnwsuB/fr0P4I5SpyjPIcMX1msk7CvT0khjo1
	 om8gzyqiCXVMI1rtuIPLnxc6fCtxUDcFuOi/yA0nfGFwF5mvjgkNjGGhC/HG8hb7+gcsp
	 UhgwFht21gXrhlyIpeOW7wVehcLfU2Dj7+B6mR0F8s/WNCyEOTR3HvtWm4Ni2kGW8Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214723;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UhfRK/WkLIBO3kgNrg2s9JlLfmELXm9z3NvWTeK9PvM=;
	b=wEWeL5JIreKYr1nbOk/qBnuZjE1EET6F4DOImJ5h9hgV72/CLQ4ztzZmk6X4DfvhUdPe
	 c52rTfAArqDwRvjpU/SX6CffATFbYQX8CgzNKaSqQf8lf30x+lPQeJ70EMOSwh8hqag7K
	 Z0E1/MomSg0IuRKkjRHxsM2CNaf3ZAz5LCRBz2psBVNK1b8L0PtnYWe9xNxTrY1COZCbJ
	 PENEsRct9+UOPaFlHiZgKKXgQWUe6mJzF3/Tlyz+mD9KCag51IjunuyX0n3eCb59IkocQ
	 IKB1dAdrTEd6eeKP3s0fhjwQd5g9vrOaTsDTL5h0h3qWtdZiR2rEZs4/4S/PxdqaWjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lyrTBXOg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.18
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazolkn19010018.outbound.protection.outlook.com [52.103.20.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D1C606A322;
	Wed,  2 Dec 2026 12:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D1C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lyrTBXOg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rVc1ItVZGhJwXUlfzGETUROJx2yqaEN7124JdKOf4cdVHm1tYZQ0ErUdsGoQYWGuMiL3KBSJU9fB3OlP6C2WkELgYoW8dAz55bZSs78OjOJNEPjfGfeMd2JJ7tv2Uj++/7B/LYi75mkL0E8I2xKzKZokrRhhRBxCjZZj1D8fTPDCjCKrO5DmL9j8wZITCAjSwWQaT3agw9m3L6FuHwe0NcSM0HlWjiApXWzvbeb3+7vINHJSv6/lHZ2jT962cjLX32z4Y0of2NzNSN6m4cqAdOQCRLpmFEWSayZiPooOUxtfzlgX8VNT96hytIam35UHMhXu4SBp5VXd+hn3ayMKWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=UhfRK/WkLIBO3kgNrg2s9JlLfmELXm9z3NvWTeK9PvM=;
 b=TW/Qzzose6kpEgOqVARkoYlBoSq8MMs/kxxU+qk8N59vFbfX9mCRxyJh66HdwxnY8Oj4mroN4qI2J6EMs2MJfD6ZS+ZIby2y39BzD1R/AA5yRlWonoFSyHyTOKTHe8+/FIMncZS4hqMOlPdpd/Sjt3N+dFnTAQB/DAP+HIk68Ncpk6T+5cPhYI/3j1Ppl3U40hLUXBWtpCe2h3kAcLE+3hGJWBGnqKb0toJ7nVmXiPPuc4NnVEpjvQgNkDe5maUiS0l0yjuTjVs5EegqlrMG+/cBEJx6qoOY/QcndDfpdagFBaNRwCKFsEw7T+D3xLt1DUvf/MZY93nC6My+v5+UuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UhfRK/WkLIBO3kgNrg2s9JlLfmELXm9z3NvWTeK9PvM=;
 b=lyrTBXOg7+a1/RsX2zC9ujbKJv/zpd0GxL2cBI4a6HqDPxcPgoXrxpTsOYLoF/j7S+/yMDsRS+nBLadjKuEgJIvoTh8pHEIKcqNouCbhynMwseWT7GNBnTPIowY1/KqPTVdRoJThaxQ78KE0TK8WdJdTxXTiXCp00pq5/ZHt6CHjmiiDGA/zSwNFeU6LjMtpz46GBMGjLN0R/dxDK+cNwPrE0exbY910rmCZys/pl/bABa8I6HP3BM4C/+Mjvb42PG7v7qlTlLvHAQDiHN2Ny34R64EcpmFof18ZsBGr07bdFMver2M9B2LR8VueEIvwJBcVWg9pQ9wLaEM9XyIS+g==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by CC6PR05MB634089.namprd05.prod.outlook.com (2603:10b6:170:206::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:32:00 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:32:00 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: David Howells <dhowells@redhat.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Simon Horman <horms@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
	"keyrings@vger.kernel.org" <keyrings@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH net] keys, dns: Limit the payload dump in
 dns_resolver_preparse()
Thread-Topic: [PATCH net] keys, dns: Limit the payload dump in
 dns_resolver_preparse()
Thread-Index: AQHdglkg4BTtoImX/EerwVLMls8yJA==
Date: Wed, 2 Dec 2026 12:31:59 +0000
Message-ID: <20261202123156.764901-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|CC6PR05MB634089:EE_
x-ms-office365-filtering-correlation-id: 8611be8b-88d7-46bc-b9a5-08df507042f0
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|24121999003|22091999003|41001999006|24021099003|4140399003|25010399006|38102599003|19110799012|8060799015|8062599012|31061999003|102099032|440099028|3412199025|26121999007|40105399003|52005399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?MzBSWmpnWEdjUHhwRDNXMk5YUTVZc3ptV2h6bk0zRHc5ODZxQTZ3MEI1eVlm?=
 =?utf-8?B?VmlCNEE0cWp3TmZPRkR5NjBvLy9ORXpLS090a0lLeGYyMXVqeHNBN2E5Z0VT?=
 =?utf-8?B?OGhJNGNjR2cwU0VUMWgyNXdtSzlEa3JMM2V3ejZ3Z3daNlhoWXZrajB3Y3lv?=
 =?utf-8?B?YVRmSlBsTmpjLzBqVE5kaXVFbDJCV0R6MlVjMTBROXJRcHNjZGh5MklvNngz?=
 =?utf-8?B?cEc4N1Y3eVpFbG5qUzBYU0ZiL2J0VE1zWTJPeEpWUW5CYnJDOWtRcGk2c2Zl?=
 =?utf-8?B?ZGJyNEo0ZlRxSldKWkVSdTRrdE43dmg4ZjZDOEttdy9Vd1dMN2dHeTVSbHA3?=
 =?utf-8?B?Y2dZTjM0RFVZWDN6Y0VycWp4UDNPMFoweCtOZkEya3RnRjMyN3J6c25wZjRU?=
 =?utf-8?B?UTJzUFBnV1RYWGlOc2ZaVFJMRGJqekozb1BUVGo3R25uQ2FZVEZZQWxub0VE?=
 =?utf-8?B?amhLUDYraUVtYjZncUpBS0JhR0ppME0rakd3SkpIY2hCT21FZk9aY05zU2Y0?=
 =?utf-8?B?ZTlNN05HSC9scTBGaW9qWklzU1l2YnNKK0l1MjJCSUkrQXFmVmFpTUVlWXdh?=
 =?utf-8?B?dk5zd2s4TXU4VldBTERqNDlKL3F2c0FXODFiVDg4VUZheU9WdmNuaWs3MjRZ?=
 =?utf-8?B?ZnprdG1wbWpPdHdaVDlUZ3NFZlJScjJUTHh3S1FyanZvYWRIOWRaRnRSekNh?=
 =?utf-8?B?dGYzUEh4ZmZNZzFubGMrK0VNeVRhcDRzekRXYzVWNXFUeXIvZFhtTXJzTi9w?=
 =?utf-8?B?bFkrcE1DOENsck5SMVFzcVliMGx0c2dwMHhROHZHV1FHUHBUNGxhZjA5NU96?=
 =?utf-8?B?TVJ4anRwd1poWFU3ZGFLU2VxU2dpSit4SVl0dm5CMks5b1RqK1BhRG1ZTFZY?=
 =?utf-8?B?TmM5dXpZekVpK0xSNWU2RmpZTVc3aGxISFNZUjF0S2pKL2tkRW1nOTFqM0xX?=
 =?utf-8?B?YkZuOTd5d214UW5jZGtXZ1Z6ZDhpRlVrdlpjc0taVkFBZnRjOVhFOGdMMU9I?=
 =?utf-8?B?bmpJcXYrbE94YlR6ellodkZKSEdzdnEwTTVYN3d1Wkd3M0ZSaUliOEFPU1A1?=
 =?utf-8?B?Zzh1WGFMSnp0dnlMR0RpcjdtazdzcXR2eW96ejRQTkthSHM0Y0twUExxTDY4?=
 =?utf-8?B?SXY0SWpUNEVUZDQwR0JzeklQeFFMb2pYQWpqbjlZV2dMK3prbUpUei94RDNU?=
 =?utf-8?B?UHVyQ3Q2SWx1WmE0TlZ2cUdHWGNRNTVxb3UrdW90b1ZUeTIxY01wc3JPdEhC?=
 =?utf-8?B?U3krRlNSc3ZyWkNqajNkbVdqMHgwTEpEQnpuUVdXdlR6RlFPWkx4RzNDN3pY?=
 =?utf-8?B?S3NZY1MxdmlMOUdvdFNGYlh0SkNrNkliTmR5U3BVVnJ3cGVkMzlzVlV2UFdS?=
 =?utf-8?B?a1JZQzk0VXBCZkoxVlJIY3JPemk4Wk5obDRPaFV3U3ZnOGRLYUd4cXFTdXBo?=
 =?utf-8?B?UndrNXJnTEs2cmZxVWh0MmdmLzRJbDVLWmRHaXlSbU1QT25WL1E3V2hpMlhD?=
 =?utf-8?Q?4K+1NI=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Y0xvR1VtVTFxVkFOMmc5RGZlUktCRkRsOXkzQTd0YU9LRjk2T2V0T0hDNFZZ?=
 =?utf-8?B?dUJwRlpiUnREaXJVcGJPRlRtVHFyQytBMVdycXJYaE42NHFQN3NjbWxmdXhY?=
 =?utf-8?B?VHNxMFJnMzJoZjhhZWJOY29tTHVYcllOa3JHb3ZoT1ZjWDBOa1VQMlAvMDhH?=
 =?utf-8?B?RzRnZ25QVWloMFlibk0xZDN4Y0Z5M1JlOFZaamFBTXZqT09hemlwaTgraFAx?=
 =?utf-8?B?OGozb1R2OTdwQm1IM2ZPY3dic3NQaXJFb3RBbGhtN1BxajlrWWs3RnlwdWZZ?=
 =?utf-8?B?ckk5cUs0NFJnaEdZa2pralhEYzNTYzhtam5hangrOUs5OGRmcllUMEl5czls?=
 =?utf-8?B?UUJMYTladjcvMS91QTc5RkgyL3h6aFVxNzNaaXNpNlh0cnpLZ2UzQmNVcXNz?=
 =?utf-8?B?QmZ4V0dCN2ZrcFovZ2NNTnl1RUJzc2o3VGtCOFhCU2ZTdHN2OVZmQWFiREU4?=
 =?utf-8?B?eFhGWDRsVEY5SlFhZ2ZkWnZMS2RyUFh6TXNLRERlaFV3Vm54WE96RTZ2aGdx?=
 =?utf-8?B?WkpjdTN5QTJUbSt3MGZKWUFPYkdodHpPQVVWb1pjdHlUeG40YkFmMVljS1Ja?=
 =?utf-8?B?eFZoenRzRUs0OGNHelY4OFFURFk0Nks1eWNzU21yUWwybnpOMy9uV3BGK1Vv?=
 =?utf-8?B?cU8ycjZyWXBvOUcxUExaNHVnbDNzem5rY0toK0JQSjFZWEVSa3lGSTkrakRK?=
 =?utf-8?B?S3Zoai9HVW0zZW9yZE5tVmJBZWNwUko1NHZUdUZ1K3hFcEtjejZhT2duNjBQ?=
 =?utf-8?B?c0FkYVIwRjZ1TU1yWWRNdU9ZeFVmMUxxM2VHU1BsTFI2dkFlajlCUFhkekQ2?=
 =?utf-8?B?NFg4V0plblV1cFdFaVlqTzF2a29IOXdmblJMQngzMWlBbVdCVnhrdkVNT3JM?=
 =?utf-8?B?R2wxYmUrYjVwOVpyWmxZWWgwMER3aHhyaEY0N0txaTd2c2h2S2Fyb0V6MGp6?=
 =?utf-8?B?VGdlM1ZONmdrdHBKUzNiS3c1V3dna2JSQ2VHaEtqeFl4ZnFMMHlFUVpuL2FI?=
 =?utf-8?B?M0pZVlB1UjJaVnFLQVlMdTZ6Mkpjd3oyRURxUEtMVUQ1bjhvVHNEay9iUzM1?=
 =?utf-8?B?NThFYXNQNXlMbEFCREJFWXZBZlFVMFVrOG1iQzlJZDZnUHNIRitmcElCQlh3?=
 =?utf-8?B?MnRUeFM0U1Bzd3I5MlRHRmIwOENTSTF4WHBmbEhwN2Z5YWp1dmMvN1MxWHBz?=
 =?utf-8?B?Mmo2Q1ZhcEFHZ09zMFphRjJUNEtqOHBqTW92dG9NbThFWkdXakhCNCtqNGxt?=
 =?utf-8?B?bWs2NGNyRjFubFNqZ2x1b1lFVDVrV2RZMTE5L2x6M2M1Mld1bkF1bzJrUVF2?=
 =?utf-8?B?YnlDR0l0cld3a3hxclZCUEZSSmtEYjdQN0RlVGJjRGZEWE5KbWE4NWZucDdT?=
 =?utf-8?B?QzVZK3p6ZTEyRGh3bEY3UnRobkVJbDNsWU5lNXlTNmFhYnp1SFZXSEFHTTYy?=
 =?utf-8?B?MkF0eHp4ZVFQakl0ZTdVUjZCOHUyYkdIcnR1MnpkM3pOc2VqWkhMazkvMXFW?=
 =?utf-8?B?ZktZYlc5amthN2tMZ0U0RTFMRDFSdWM0L3MydTF2eGFtNlhVMllOZ01BSEZh?=
 =?utf-8?B?dmZ4cFo1T3huNmFMWmtMYUpuZzZMa1JDOE5wb3BuWGN3S2N0WmxLc0hycE85?=
 =?utf-8?B?cVhwa1pST0NoRCtkUzViN0o1Tk1lbm1nZEZLOEs4dklVV2NSM0ZTRmdZc1Vk?=
 =?utf-8?B?MUtneWMrc0lnOTZEZzhKakRUQjVOU1EwekgzWlVMWmtYb0dwbVZZcjRzakd2?=
 =?utf-8?B?UjdaaXNUS1pJb2hOSHUxS0xsT0F1R25NOGVYNVpOK0hPZUpISXlXQWQwTVNi?=
 =?utf-8?B?SW10VzJYOTdWSThHUUhKRUdZTHl4YUxPUHY0eDZ2UnUvbDBjTEdSN2U5cVF4?=
 =?utf-8?Q?NNIGBG/nF/NDt?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 8611be8b-88d7-46bc-b9a5-08df507042f0
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 12:31:59.9501
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR05MB634089

V2l0aCB0aGUgZG5zX3Jlc29sdmVyICJkZWJ1ZyIgbW9kdWxlIHBhcmFtZXRlciBzZXQsCmRuc19y
ZXNvbHZlcl9wcmVwYXJzZSgpIHByaW50cyB0aGUgd2hvbGUga2V5IHBheWxvYWQsIHVzaW5nIGRh
dGFsZW4gYXMKdGhlICIlKi4qcyIgcHJlY2lzaW9uLiAgYWRkX2tleSgpIGFjY2VwdHMgcGF5bG9h
ZHMgb2YgdXAgdG8gMU1pQiAtIDEKYnl0ZXMsIGJ1dCB2c25wcmludGYoKSBsaW1pdHMgdGhlIHBy
ZWNpc2lvbiB0byAzMjc2Nywgc28gYSBsYXJnZXIKcGF5bG9hZCBoaXRzOgoKICBwcmVjaXNpb24g
MzI3NjggdG9vIGxhcmdlCiAgV0FSTklORzogbGliL3ZzcHJpbnRmLmM6MjY1OSBhdCB2c25wcmlu
dGYrMHgxMDE5LzB4MTJhMCwgQ1BVIzA6IHJlcHJvLzI4NAoKV2l0aCBwYW5pY19vbl93YXJuLCB0
aGlzIHBhbmljcyB0aGUga2VybmVsLiAgT25jZSBkZWJ1Z2dpbmcgaXMgZW5hYmxlZCwKYW55IHVz
ZXIgd2hvIGNhbiBjYWxsIGFkZF9rZXkoKSBjYW4gdHJpZ2dlciBpdCwgYmVjYXVzZSB0aGUgcGF5
bG9hZCBpcwpwcmVwYXJzZWQgYmVmb3JlIHRoZSBrZXkgcXVvdGEgaXMgY2hlY2tlZC4KCkNvbW1p
dCA5YzQzOGQ3YTNhNTIgKCJLRVlTOiBETlM6IGxpbWl0IHRoZSBsZW5ndGggb2Ygb3B0aW9uIHN0
cmluZ3MiKQpmaXhlZCB0aGUgc2FtZSB3YXJuaW5nIGZvciBvcHRpb24gc3RyaW5ncywgYnV0IHRo
ZSBlbnRyeSB0cmFjZSBzdGlsbApkdW1wcyB0aGUgZnVsbCBwYXlsb2FkLgoKQSBwcmludGsgcmVj
b3JkIGlzIGxpbWl0ZWQgdG8gMTAyNCBieXRlcyBhbnl3YXksIHNvIHByaW50IGF0IG1vc3QgdGhl
CmZpcnN0IDEyOCBieXRlcyBvZiB0aGUgcGF5bG9hZC4gIEl0cyBsZW5ndGggaXMgc3RpbGwgcHJp
bnRlZCwgc28gdGhlCnRydW5jYXRpb24gcmVtYWlucyB2aXNpYmxlLiAgVGhlIGZpZWxkIHdpZHRo
IG9ubHkgcGFkZGVkIHRoZSBvdXRwdXQKd2l0aCBzcGFjZXMsIHNvIGRyb3AgaXQuCgpUaGlzIGJ1
ZyB3YXMgZm91bmQgYnkgYSBmdXp6ZXIuCgpGaXhlczogZDQ2ZDQ5NDIxNGNhICgiS0VZUzogRE5T
OiBVc2Uga2V5IHByZXBhcnNpbmciKQpTaWduZWQtb2ZmLWJ5OiBZaW5namllIFdhbmcgPHgtcHJv
ZmVzc29yQG91dGxvb2suY29tPgotLS0KVGVzdGVkIG9uIHRvcCBvZiA0ZGNlOTdjNmMyNjUgKHg4
Nl82NCwgS0FTQU4pIHdpdGggZGVidWc9MSBhbmQgYWRkX2tleSgpCnBheWxvYWRzIGZyb20gMTI4
IGJ5dGVzIHRvIDFNaUIgLSAxIGZyb20gYW4gdW5wcml2aWxlZ2VkIHVzZXIuICBXaXRob3V0CnRo
aXMgcGF0Y2gsIGEgMzI3NjgtYnl0ZSBwYXlsb2FkIHRyaWdnZXJzIHRoZSB3YXJuaW5nLCBhbmQg
cGFuaWNzIHRoZQprZXJuZWwgd2l0aCBwYW5pY19vbl93YXJuPTEuICBXaXRoIGl0LCB0aGVyZSBp
cyBubyB3YXJuaW5nIGF0IGFueSBzaXplLAp0aGUgdHJhY2Ugc2hvd3MgYXQgbW9zdCAxMjggYnl0
ZXMgZm9sbG93ZWQgYnkgdGhlIGxlbmd0aCwgYW5kIGFkZF9rZXkoKQpyZXR1cm5zIHRoZSBzYW1l
IHJlc3VsdHMgYXMgYmVmb3JlLgoKSmFya2tvJ3MgIktFWVM6IERyb3Aga2V5X3R5cGVfZGVhZCIg
c2VyaWVzICh2NykgbW92ZXMgdGhlIGtleSB0eXBlIGludG8KaXRzIG93biBtb2R1bGUgYnV0IGRv
ZXMgbm90IHRvdWNoIHRoaXMgbGluZTsgdGhpcyBwYXRjaCBhcHBsaWVzIG9uIHRvcApvZiBpdCBh
cyB3ZWxsLgoKIG5ldC9kbnNfcmVzb2x2ZXIvZG5zX2tleS5jIHwgMiArLQogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvbmV0L2Ruc19y
ZXNvbHZlci9kbnNfa2V5LmMgYi9uZXQvZG5zX3Jlc29sdmVyL2Ruc19rZXkuYwppbmRleCA0NTEy
NDc4NjRhNjMuLmMxMmJmNDdkNjM2MyAxMDA2NDQKLS0tIGEvbmV0L2Ruc19yZXNvbHZlci9kbnNf
a2V5LmMKKysrIGIvbmV0L2Ruc19yZXNvbHZlci9kbnNfa2V5LmMKQEAgLTEyMSw3ICsxMjEsNyBA
QCBkbnNfcmVzb2x2ZXJfcHJlcGFyc2Uoc3RydWN0IGtleV9wcmVwYXJzZWRfcGF5bG9hZCAqcHJl
cCkKIAkJZ290byBzdG9yZV9yZXN1bHQ7CiAJfQogCi0Ja2VudGVyKCInJSouKnMnLCV1IiwgZGF0
YWxlbiwgZGF0YWxlbiwgZGF0YSwgZGF0YWxlbik7CisJa2VudGVyKCInJS4qcycsJXUiLCBtaW4o
ZGF0YWxlbiwgMTI4KSwgZGF0YSwgZGF0YWxlbik7CiAKIAlpZiAoIWRhdGEgfHwgZGF0YVtkYXRh
bGVuIC0gMV0gIT0gJ1wwJykKIAkJcmV0dXJuIC1FSU5WQUw7CgpiYXNlLWNvbW1pdDogNGRjZTk3
YzZjMjY1NTQ0MzQyZTcxNmU2MmZkMjRiYmIyMzI1OTBjNQotLSAKMi40My4wCgo=
