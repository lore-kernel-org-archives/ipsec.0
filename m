Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256116;
	b=rXZxAjd6T056M2/P2O4CVjbVfc9OTb8ZmALTpBeqnkyivIS1QlwikO5Pf1z40sNoMr2J
	 TlggWJ5TVLxd2xuMbfveK0u/3mtSnyEkn9EnpCLqnisshixi07/7AHyKQOhhjtMS0krSO
	 ONBhe25IWLX8frgJp65LemmZVKMJnugcIXdXnFANPNyx+RlHB3b5NfJVug7AMl7GhnTBn
	 c06SWE3o4mrak3cNde0RIweZl3Q/Loy0FP5CmHFoXAon82S3bdbcSVZvcQLbdzNKcGpGJ
	 c05aArRfjQgAA1qk94n70R6ZHrZObwATIanl0o6dmRtsBV25ObcHzXZcjQJ2ILTeLdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256116;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=j8xpQ1KggcipoItzKg2u7nMDH3WLp+AP2l4DtIKuBXM=;
	b=aQEyzQ3OFWcubDXentOebBHBGQzlTlOK/pL53IFdthBVNuQC9Cblt8Z3lFlpHQLXFo67
	 s0wM4IBvtyGnc64RWE6b6JlpZqK/Y+pCpXemECmBytYeDiX8lToBVt0owPDMgTJdaI2NP
	 RO/HAw98oAyF+WJ79J94EdVBo+o8++Q6ip5RnDukvylRsyncXpCO3yGKCopPOIgfKx5tI
	 Jex2nVHVEP5i5q7XkEiSHFDpQE2/aCxXHAmsJqSYH0F4hyiSFioG7v2rATgZj5BiRz3qk
	 wlqZlowqgT6FVTf/47OKtvdZX51a7f+30t4nZmglpIG+KRklc8b6M2l470MT4yKqtIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b="iY/0lNN+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.91
Received: from alln-iport-4.cisco.com (alln-iport-4.cisco.com [173.37.142.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C376606A327
	for <ipsec@lists.linux.dev>; Mon, 14 Dec 2026 13:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C376606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=iY/0lNN+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2797; q=dns/txt;
  s=iport01; t=1797256116; x=1798465716;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=j8xpQ1KggcipoItzKg2u7nMDH3WLp+AP2l4DtIKuBXM=;
  b=iY/0lNN+NGdJicO6B4Pgnal/wYF3jkW3DYaaWpMv6eLBSOpEz1Q7DZWk
   yC6NMFl3MzvZ2XyA3HY7U7zM4QztLQ+yW8SQJXdhsenC6lzXT9JRCg0bQ
   r2+XpuYnuFU/FyEa1lDHiGcTrRefWgSig07kId13yaN496t2K/axRwhPc
   BfgZ21gNzxVPFqZbdnXYIGT6N1+XqathbsTL9v+AMCyOqdRrMWY5hd7RY
   Jbq4HSIQTbAQ70FlIDt7q/UKRfaLN0lW6A54hs9mriooTnkg917hW9F31
   3+fB3u0szOe04+6GGZI913JapilwbEsCS2wdOFEYWCEkSI720u+M3MKQ2
   w==;
X-CSE-ConnectionGUID: zlpe70jQT4CjcaGZz1yPoA==
X-CSE-MsgGUID: EV6sCvzmRfe/A+8S4YHvCg==
X-IPAS-Result: =?us-ascii?q?A0BrAgDE8h9r/5MQJK1agS6BK4FuUxZzAoEREkmIJQOFK?=
 =?us-ascii?q?4h6niwUgWoPAQEBDy4PFAQBAYUFAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBA?=
 =?us-ascii?q?QEKAQEFAQEBAgEHBYEOE4ZPAQyQFQEEERVSEgF1CicEDgUIGoJhgnQDAQIOr?=
 =?us-ascii?q?0RzAoodeIEBM4EB4DEBBQYUAYE4iGIBhXw4hEcnG4E/CkSBV4MogmEBBIEoA?=
 =?us-ascii?q?RIBI4QUgjAEgiKBDIJWhTSSPoFKeCwBVRMXCwcFgWgDKi8tbjIdgSM7Fy9YG?=
 =?us-ascii?q?wYFgRyBHoESgQNbgSsmXQEhgQaBdgKCUIIAAgFGQQ4HRVMJJT4FEkckIggSC?=
 =?us-ascii?q?QETGiwKgRo1PAkmPxUMZwsaBWEIAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CK?=
 =?us-ascii?q?AYVIQuBCxoFB20HFycCbT03FRkDBIE1BZU+gx8BAYENKgKCBQ4fpQOhfQqEI?=
 =?us-ascii?q?4wmjT+IMheEBJQaklWZCCONaJYFhQ8CBAIEBQIRAQEGgWg8aXBwFYMiUxkPl?=
 =?us-ascii?q?nzJYno9AQEHAgcOAwuBaJIAAQE?=
IronPort-PHdr: A9a23:RUwgERbebiE3B8W6JXi4f6T/LTAchN3EVzX9orIuj7ZIN6O78IunY
 ArU5O5mixnCWoCIo/5Hiu+Dq6n7QiRA+peOtnkebYZBHwEIk8QYngEsQYaFBET3IeSsbnkSF
 8VZX1gj9Ha+WXU=
IronPort-Data: A9a23:Yi7idq4/gByS+dsRqewr2wxRtHfGchMFZxGqfqrLsTDasY5as4F+v
 mEZXG3SM/vbNGegftBwOojj/ExUvpKAyN9gHFFtq3o2Zn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo8qUzBHf/g2QqazhNt/rZwP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eL4kA97kvA1hyq
 dcaIzkiXALaltqx6efuIgVsrpxLwMjDNYcbvDRkiDreF/tjGMiFSKTR7tge1zA17ixMNa+BP
 IxCN3w2MlKZP0In1lQ/UPrSmM+hgHX0aTxTqHqepLE85C7YywkZPL3FYYCKKoPbG50L9qqej
 k/4oX/SHAMfDtKSjhPGoknwt8/RtiyuDer+E5X9rJaGmma7x3QIBRY+UVqgveL/jk+4RsIZJ
 0EKkhfCtoA78EitC924VBqirTvd5lgXWsFbFKsx7wTlJrfo3jt1z1MsF1ZpQNcnr8QxAzct0
 ze0cxnBX1SDbJX9paqhy4qp
IronPort-HdrOrdr: A9a23:dkc7rKjh61fI6fswwYpPRrjUa3BQX9B23DAbv31ZSRFFG/FwyP
 re/8jzhCWVtN9OYhAdcIi7SdW9qBPnmaKc4eEqTNGftXrdyRSVxeZZnMffKlzbamDDH4FmpN
 1dmsRFebnN5DtB/InHCWuDYqsdKbC8mcjC65a9vhJQpGpRGthdBnJCe32m+zpNNXF77PQCZf
 2hz/sCjQCNPV4QacO2DGQEWe/sm/3n/aiNXTc2QzQcxE2rlz2H1J7WeiL04j4uFx9fy7Yr9m
 bI1zf++riitP+DzBrd3X/47phdmtfto+EzSvBkjPJ7FhzcziKTIKhxUbyLuz445Mu17kwxrd
 XKqxA8e+xu9nL4ZAiO0FvQ8jil9Axrx27pyFeej3emi9f+XigGB81Igp8cWgfF6nAnoMp33M
 twriGkXttsfFH9dRbGlpz1viJR5w2JSL0Z4KguZklkIM4jgXlq3NUiFQ1uYc899WnBmf4a+a
 FVfbDhDbBtABKnRkGcmHVzy9qxWXl2NBKHTk8e/vGx6VFt7StEJ49y/r1Dop/Gn6hNEaWt64
 n/Q9RVvaALQckMYa1nAuAdBcOxF2zWWBrJdHmfOFL9Ccg8SjrwQrPMkcMIDduRCdU15Yp3nI
 6EXEJTtGY0dU6rAcqS3IdT+hSIRGmmRzzixsxX+pA849THNfDWGDzGTEprn9qrov0ZDMGeU/
 GvOIhOC/umKWf1A45G0wD3RpEXI3gDV88evMo9Rju104n2A5yvsvaefOfYJbLrHzphUmTjAm
 EbVDy2P8lE5lDDYA6OvPEQYQKYRqXSx+MELEGBxZlh9GEkDPw/jjQo
X-Talos-CUID: 9a23:wKXJMmC2x6vdpRz6Eztj7ENLQsIcTiH2znzZDH2qUHdRT5TAHA==
X-Talos-MUID: =?us-ascii?q?9a23=3AWWn1tw/7ZNezQoyLlk+EvLOQf+pWvb+FFlIIq5s?=
 =?us-ascii?q?L/ODHZRcsCheDpzviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-10.cisco.com ([173.36.16.147])
  by alln-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 14 Dec 2026 13:48:35 +0000
Received: from alln-opgw-4.cisco.com (alln-opgw-4.cisco.com [173.37.147.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-10.cisco.com (Postfix) with ESMTPS id 14C6918000264
	for <ipsec@lists.linux.dev>; Mon, 14 Dec 2026 13:48:35 +0000 (GMT)
X-CSE-ConnectionGUID: fh+TDwicQECUSichzgPyKw==
X-CSE-MsgGUID: QXVOA3KDSguj2hC/6SeOKQ==
Authentication-Results: alln-opgw-4.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,100,1794873600"; 
   d="scan'208";a="95555710"
Received: from mail-northcentralusazon11013043.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.43])
  by alln-opgw-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 14 Dec 2026 13:48:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dT548sO4/30ZrY21K+xHOmiNrPvTYKXWNPEfME7QkIgkcBLckKQNKyb6jYUp6Uo2wv1VsSKQ7wwYNiJgf9xcnZ1QIypjwKj1v21IR8mEyLr8W0mAAidae8pQ6f+8typnjPKXQNOcQEQ1XC8QdKPh3GSgf1/T25uUe01KWnqWOTI8pP9e2pHbLmvV8TIEiOVCvsAPmWKj/SczJCC8uKkWP4z09mo8N8GcmFCnqFe8E0XZtAoQrcsOOj3rJfMYBJdafZhuFT06mpkweAtGDGJs5F+w6WhQfefWoo5BOEQqqcFuJb039NGITfbSdrjpDtqhLLY95Qdr2e0Hmjyp6i1mEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j8xpQ1KggcipoItzKg2u7nMDH3WLp+AP2l4DtIKuBXM=;
 b=MM0v/lYXFvkLYS9gjyte3Fw3ZE0KVr2z7VdMtLWeJ8pyp/jwcRP2xMlW0EeUwt1y5EBULTNoq/oZOyv9BbjnItprdkDWsnJtZutscl86LAxRK/6mCA77DIiXPdzj+Q2nj8x1MzlBp/9tORSl/gA9OKXO/H5Hvkzxg04qELIxec5XRS3l58H2kPCQZ9yRWE83HPJOwtv3r7Arigb94quaHqzLyJjjTWaCFEX/QhTMRrJXrVwlNI/rttDOvEWyORwzPAKy9b+t/e13uEB/jMniGCH75m8ib9bO6y0Mdour/SN4lbFBAE3Fu764hC7o4frR9os6yNXcm6qTnU915LGd8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from DS0PPF5812CE227.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::509) by SAWPR11MB9710.namprd11.prod.outlook.com
 (2603:10b6:806:4c8::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 13:48:33 +0000
Received: from DS0PPF5812CE227.namprd11.prod.outlook.com
 ([fe80::a3fb:7849:c176:5b6d]) by DS0PPF5812CE227.namprd11.prod.outlook.com
 ([fe80::a3fb:7849:c176:5b6d%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:48:32 +0000
From: "Andy Crichton (andcrich)" <andcrich@cisco.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "ipsec@lists.linux.dev" <ipsec@lists.linux.dev>,
	"steffen.klassert@secunet.com" <steffen.klassert@secunet.com>,
	"herbert@gondor.apana.org.au" <herbert@gondor.apana.org.au>,
	"davem@davemloft.net" <davem@davemloft.net>
Subject: [PATCH ipsec] xfrm6: reject transport header offset overflow
Thread-Topic: [PATCH ipsec] xfrm6: reject transport header offset overflow
Thread-Index: AQHdi8clv+wv3Z4cUku8LGfLNeS9DQ==
Date: Mon, 14 Dec 2026 13:48:32 +0000
Message-ID:
 <PH4PPFABB70E9EB9548FEEAEA33C4DCABACD8502@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PPF5812CE227:EE_|SAWPR11MB9710:EE_
x-ms-office365-filtering-correlation-id: 35ade319-ef10-4d77-d9d7-08df59e8f186
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|38070700021|11063799006|56012099006|18002099003|6133799003|3023799007|10067099003|261021135927099003|261022075727099003|261021130227099003|261021133027099003|261022115727099003|261022105027099003|261022113327099003|261021123027099003|261026140227099003|261026130827099003|261021121427099003|261026135527099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003;
x-microsoft-antispam-message-info:
 saSILcEoAHopuIsd8e13kDrjfGFLjmCJMF8xbJSGmG2vUvkgze7XKltsglTjj0cHZfps3ju/PnKk7mbkXp+0yD7G3RbYQiUFb14FZ7llvzLelApA1yO8K3+VdWexYcDmWFkduhEfLmyB7Utf39OUpW7rlcIPUBaSZQZ8let7JjijGo012F3bOgS1IxP2voyYtbMlL9mc7rFMLiIYvQDs/ioiEX8T52ZmwAqNZDj70ADlXnjyzjNK9uq4EhRMSGyl4170hwj4JIFtSaJgVgRAgNzBH1Tk0Cty5Ztc/vNY1x0qrfHmwGVuYxyb9VPdszZJVifZtpRHecZZePPGM7XO1lmxQXeh/cbiCviUKxvnkU5yig/1FYXLRhWXjoZCvNb3IYKyisxyopBm0cAXlUEpWtFTnhkvZn4XfxA59no+4tWWcv5xqHjMrjnc39jtrcJgNV/xlQV1srm3We8To4J60PmBCYK1MJgtHm9iqgfKJiFeSWe1r3PRUMdiIvky4axJVno3F+3BswaG7dHVpVZOUsMgToFDzCgyKr8Tw5GQRcrBHx5dwE8OffaNFoSl9W+AwvFt9EnEpyuGL4tHWbXPMVf/6RiQZfqY7ERUxEl7RkuDkEzGWpdwBtJWkEtBlDW0u3tV1IM5l5IV8yBFqY5dx2l8ZbTj7uHX3KxbNJAsgmY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PPF5812CE227.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(38070700021)(11063799006)(56012099006)(18002099003)(6133799003)(3023799007)(10067099003)(261021135927099003)(261022075727099003)(261021130227099003)(261021133027099003)(261022115727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261026140227099003)(261026130827099003)(261021121427099003)(261026135527099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?pLN+HsP8IyRUI0I99TNxVIHNeH4A/xw1Khemr46Ia/9Pf9rqd8/40Ahk7z?=
 =?iso-8859-1?Q?7AfcKyVKorZzyVekamL7g5qfqc4cZKyqxx6zRffdR/6cGsAGsoXnix7UPR?=
 =?iso-8859-1?Q?7h24pxtOpYmELXVYfjeMlET8obnY8OgUrEt2sgbaFotDNVNMgQ5TvZYWTu?=
 =?iso-8859-1?Q?xA532qoGqgn54fo/gDUBCjWQx4SfQDTkdhYdPVjirES6QOLQ1bjONE/onS?=
 =?iso-8859-1?Q?Gr6vxIvJoaLpK19ZkJt1KrusTAYGenu7itlW++1PkOSD1dFRrP84e8nwhD?=
 =?iso-8859-1?Q?/h3a2OUbRcYN+BvuW/eFGf8HUXOrHtr1IKmPzOP4cdlJ58qt3d+4mwFdFB?=
 =?iso-8859-1?Q?D7Lr2LxD5/944iww8R9GA6oAIeFf7CUgCqEqhwOzSfOsGeyun8AfJvHfrL?=
 =?iso-8859-1?Q?vGILxV5MiT6oeA/q46hO0UqCEbyt2aVKEGcbt7jLF+x/eTdiJ4cHIXZOxm?=
 =?iso-8859-1?Q?iKu6m0voAKH9tZ6mdUpasjz4dyAITZSs+mTQUknQoOMVvZBMyVVqG5hcNE?=
 =?iso-8859-1?Q?misJLjR9ju7naGqtvmBlrEHss48HTTWWwZezFibmjIbM6s6D2hjCMP46hz?=
 =?iso-8859-1?Q?zTqL/xUVjAxO2j8zB3/dQp3Tgp0+GwZKPiVV984dYfxdVK7jOVemWwG9dL?=
 =?iso-8859-1?Q?FUtCEC8VPcYXl8EhyP6Gxhvl8PVcOV51nwcQyQo97D5gONC0d5A/SJYzAq?=
 =?iso-8859-1?Q?eXliFvNkB/5TsGvFnVQ+CKNrEjEhmLXKsnT1m1uJYqgtmhTF0vFY8FnLKw?=
 =?iso-8859-1?Q?6XhfIeElSAwDDlvQD6bJTdyWwuW+dL8ZnwNXCUPiNY3Eu1aOKLoTBJL+BT?=
 =?iso-8859-1?Q?Xz0eqG3xbE0/xjMapliJ86YHaJKVSYXJdBToPw573M06QoWlS7kpVi1dx2?=
 =?iso-8859-1?Q?wWgVFpuhPG2XWA4lrjE5CTxOfjxjK7yW6g/JXlExCYwIgHvzS4Bn41j9A/?=
 =?iso-8859-1?Q?A/FbSzxE4KgFBJVx3kVj2OthQCM5QqzCMDiAXqrrxonCfRHeftAxbQxjVs?=
 =?iso-8859-1?Q?yUAb/gGWLEPlWU9L4CCR1GmxU68QQgDiHeNRckkHpg6GBxsGWPuWO7F8f+?=
 =?iso-8859-1?Q?G5koIYHktBX4Pz5MC00guwKcK68/YtOneZO+wng2bOVDe+BXnuw0zGGVLZ?=
 =?iso-8859-1?Q?f+5sRGbLeFVfiRAq24rLjs/HPn/XsIy3GmLAM0LI2GztbnNOPETCJ6MQZ4?=
 =?iso-8859-1?Q?fv3pV3EAkV8i0vYAIbjSqrPPusazYnBaUOxnG+hzi/uw4UA6fsD7GB2Rfi?=
 =?iso-8859-1?Q?7ch4AZyigYX4V1apnuNhiCx34XslPHK1DgZnOeDkFjtThBFLsfs8CTZIco?=
 =?iso-8859-1?Q?vY/kvBMKGI/uTUHSe/HWiN8jiGyU4zZGbJlMEk74G8kQgZSKhvRcrgYYaB?=
 =?iso-8859-1?Q?+eit0grTqBQA+WU11rMfEMYwJoG8lxhhV/cPgQ5e2QzCGzJ0H9m1ZCEicu?=
 =?iso-8859-1?Q?oXU2TzZpGgFkLI5tX97iwxjYZ/vHa6jX/8Yb4+FqiBhu2rvnj6JjCK5svj?=
 =?iso-8859-1?Q?B//ivUBWBsQv+Uq+qoQEDsWR/ywROm+qGac7qE2sq5J1UtdblrkIqfMiha?=
 =?iso-8859-1?Q?HG+fLXzTuybEoD7HTewlxGt79Vc8PDfz6yPwgtJkdouWi0uusgymSrTJII?=
 =?iso-8859-1?Q?JLw8K1zgDjVwPUZHkezmOmYt72yVLg8U4Lnm/K0ezu0bK7JlhqMyCIFOmX?=
 =?iso-8859-1?Q?iwIWoCr6QnLbXiMc4ISHxvCCFPtbzZB1LAN2yZYVg/4hNwUaIRgtUbPVuI?=
 =?iso-8859-1?Q?RjS2yiktptr1vE9RnEAuXnfvE8XHfDuwSltoT0xh13jNZH?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	WNabyGNPY3O+KYkhB1TtLvtHqZbs4sIGeq6dSC031G5nz1eDUP5tS5bxu5Y/rPm/H4r2B4WQjCRPDlKZ5VeHimIzNb+LswP1cvXEnYEarAJvDl/RmkvysJUpCMCo4FXwEADpDttJqLrj3+DXpLTZkfrOZV8DUTW5QATMvXlKSkMFv0ZkXfdPIqZ/BxCAII4X7trqJvQ6gzwA12hPZVZXL5SoScVoMu7F8sJadNVR8bhVTtyUp0OWv4QIzlo3B5j8tmdknLE7iVFaz4hSu6w9o6gLSfUBhwyr+X78jLDAaK96eCgWMaO+ryD0z+NhxSkDXBqmMfSE08SgIQEZdxzo4Q==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PPF5812CE227.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35ade319-ef10-4d77-d9d7-08df59e8f186
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 13:48:32.9275
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kICcFnsBPHSA2ooYOP+XqxZtG4UayTpfOmBc7kxQCl0HotVW1lG71vphbjZ/X/SqETS474nPXrExIwJcPPI8zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9710
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-4.cisco.com [173.37.147.252];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.252, alln-opgw-4.cisco.com
X-Outbound-Node: alln-l-core-10.cisco.com

An IPv6 packet with 32 Destination Options headers can make=0A=
xfrm6_transport_output() assign 65536 to the 16-bit=0A=
skb->transport_header. The offset wraps to zero, and outbound AH=0A=
passes a negative header length to memcpy() in ah6_output(). KASAN=0A=
reports an out-of-bounds read.=0A=
=0A=
Return -EMSGSIZE before assigning an unrepresentable transport offset.=0A=
Apply the same check in xfrm6_ro_output(), which makes the same=0A=
assignment.=0A=
=0A=
On IPsec master (7.4-rc4), the 65,528-byte=0A=
reproducer triggered the KASAN report before this change and returned=0A=
-EMSGSIZE after it. A 65,496-byte AH control packet transmitted with=0A=
the change. Reproduction requires outbound AH state and policy plus=0A=
raw IPv6 packet send privileges.=0A=
=0A=
Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff=
")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Andy Crichton <andcrich@cisco.com>=0A=
---=0A=
Earlier patch: https://lists.openwall.net/netdev/2026/07/31/444=0A=
Review: https://lists.openwall.net/netdev/2026/08/02/74=0A=
=0A=
Reproducer packet and script available on request.=0A=
=0A=
Apologies to the maintainers for my earlier HTML email.=0A=
=0A=
 net/xfrm/xfrm_output.c | 8 ++++++++=0A=
 1 file changed, 8 insertions(+)=0A=
=0A=
diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c=0A=
index 60ffe9549..be68296dd 100644=0A=
--- a/net/xfrm/xfrm_output.c=0A=
+++ b/net/xfrm/xfrm_output.c=0A=
@@ -6,6 +6,7 @@=0A=
  */=0A=
 =0A=
 #include <linux/errno.h>=0A=
+#include <linux/limits.h>=0A=
 #include <linux/module.h>=0A=
 #include <linux/netdevice.h>=0A=
 #include <linux/netfilter.h>=0A=
@@ -179,6 +180,10 @@ static int xfrm6_transport_output(struct xfrm_state *x=
, struct sk_buff *skb)=0A=
 	skb_set_mac_header(skb,=0A=
 			   (prevhdr - x->props.header_len) - skb->data);=0A=
 	skb_set_network_header(skb, -x->props.header_len);=0A=
+	/* The u16 transport offset must not wrap or become the unset value. */=
=0A=
+	if (unlikely(hdr_len >=3D U16_MAX - skb->network_header))=0A=
+		return -EMSGSIZE;=0A=
+=0A=
 	skb->transport_header =3D skb->network_header + hdr_len;=0A=
 	__skb_pull(skb, hdr_len);=0A=
 	memmove(ipv6_hdr(skb), iph, hdr_len);=0A=
@@ -209,6 +214,9 @@ static int xfrm6_ro_output(struct xfrm_state *x, struct=
 sk_buff *skb)=0A=
 	skb_set_mac_header(skb,=0A=
 			   (prevhdr - x->props.header_len) - skb->data);=0A=
 	skb_set_network_header(skb, -x->props.header_len);=0A=
+	if (unlikely(hdr_len >=3D U16_MAX - skb->network_header))=0A=
+		return -EMSGSIZE;=0A=
+=0A=
 	skb->transport_header =3D skb->network_header + hdr_len;=0A=
 	__skb_pull(skb, hdr_len);=0A=
 	memmove(ipv6_hdr(skb), iph, hdr_len);=0A=
=0A=
base-commit: bc86677763374a47d1722270f7bc5d37d586708a=0A=
