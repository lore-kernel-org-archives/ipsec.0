Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429935;
	b=lqCUInaNNUjm7l8Zw6dJPTj8+TxrYDepXxvmoRCuPBAX43t8fGwAJqnCkfcF7B80y1S7
	 n9PwORYXHXoLsRZG3ypYmdX+VBSm+cr5OF7xGyKyKpHJDcLeJOCO7v3FR1ICaBsPD2V2h
	 qzKqoPQoELp8qXfMyzjdVJAeTutmbGg9ovw0Vd4zz69tV4a3acy1zwctnn2z/4P0f3CtC
	 osTzSfslm/ttoQo536bna55tXcYnOmK0Jf1dl9Sque00dGKyo4duwJ1Mt3Ru+0IO2KJAH
	 3J+5x3NQhmaLwQthLqh5JogyqL6I7eGSHPna3dBB6Kwb2x3++VKCITow0yy1mWP/xNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=XZ8QSxmJ47fSdnswdCp6r9+42hmkZ7i4YwEfZrnPrO4=;
	b=0QbmWnXDzERiGZPPxlG7tB0ypQ4LCThM3s7MBnpjoRmvRMK67jk9o/rLjkaUR5Ukgnv2
	 QaI2z51a0akcMqs1Ga4wTYGuz18Ym/kV3yc0ugs4WAHXj3gElR7qwMXjVGz/FygEOEBPO
	 R2YIu30caDv+99MeIo5ZCeW9KV0WXzQ4SXYYjn+QdJzeHbc+vnVMlkWnfUbiF/XD+vh9z
	 vdKoWeHBbA0OQAHLi5CZOgI6Ee3zc7IqfAp3kGwvc5ygroiHD1p72huci2rBq/kGhVKgh
	 mQre0szrXiJdg8jg2JfZInUcEzLj+HN7BjsPqzk6aSLfLolxoyLDKauD3pk2KNHYfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmtAtOyB;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDC6606A69A
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 14:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDC6606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmtAtOyB
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so475189eec.0
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 06:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429934; x=1798034734; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XZ8QSxmJ47fSdnswdCp6r9+42hmkZ7i4YwEfZrnPrO4=;
        b=TmtAtOyBfOARw6qwK5qvm39LDIdpZ8b0kRUowu0wBB/JI+mIJNo8quI4b6rhy86XMm
         v0egSF+Q1zfO3bmmHUjms4/KUZBrY1jIBhk17D/yd7xi5DJVw5c2ekbFZzOjxOhwZW/I
         R+UP9a6hgbuQhEr9Y7xDPCsqNlPz8MYSd3kZkPU2SLf4Jwx9+Cfn0B3Mo1UXVcvn518J
         uywDXYzstRw1f6dWS/n7RO4GMVGm3ba6X0wdSDab8oCa6ekUONIXzLvn3zoA4DAgJmND
         J1S+/7PwSy5eS4xSGO46QV6l2n52W9U09phTkMhJIX0CHLdTp8pr0ysc+l+Ruh5auunM
         ikxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429934; x=1798034734;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZ8QSxmJ47fSdnswdCp6r9+42hmkZ7i4YwEfZrnPrO4=;
        b=WNiKhCgeuE2G433c/f8FmvhVzwbmvQ2Dj4nid0B8I03EqGza3qxXWbxqk7NfNF/XFe
         v+7TQSaeCuoTsN0AhAY0vVIdg+0iPZAErWs8ETDdm2f0nylXEkqRGZBMzYlF02GZnXN/
         PdekUmpAICg3LsRoRUOzE54pgiOHhLcfPZ407Di/fC+pkYGU869F9ZjN2JpuJpGVqway
         wJHEsNEZty5B3/sTn7wZ/6GeQTjkgvF371vV2JLUG27Eoob3ietZlHpV1D/VUF3Pq9Vm
         zfdmuChPzFJHHfeECLlFZ7ksqJ4DcgG4XTr1+lt0tYNOznWmYERkv5tPZDP1rSKbFnoU
         AdVQ==
X-Forwarded-Encrypted: i=1; AL+hErGFCbehIgC09dtdNhzXS4VzoHwn1oVVzWJP7ccjY3WX+WdmZiywyIw2d1+3l83wG6U4Qmb+KQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFMWNz+A59cuYQVmyD7E0F4QIMzb89Avk6Yt3znUl4jQixfM88l
	nFpIRNk9WJ5uUwa2FVgQSeNRjVXI16r8B9SiKf7NEDkChzvkK51JMdWT
X-Gm-Gg: AZFdTZfhdkvOmAZA7jXXY/uTxXtMpSXHlGgl7DLlgBAdFLxjxO0ZO6uv1sKkzlmouqu
	zkd3CLhSPDOxVdTIVZIzi1LfvSLJMcyTsy31RzTtum+FXWey+qWoDyPgFzQ2OayuiCefLnLMIvV
	p33QZM1v/fpO/E9XbjdjbAbsI7NdlqDxIDmiauS2g7tQF3Up6v0dVD9lQ2z+OVX9OmPXSCDYqbP
	0Pgl1ieJ8TUyIskOMMfywSJ0j8Zm4GDmsL0wAgV0qlSiR4UMbR3SgdkuRanHo/CMOcbc49No1XQ
	uGA3DX+4GL75xG7V7yBjK7nJ0sCGM+/2czdw/TPw0bQVRvHoD/wL7jIJ4/5xGfayFeD2spWlfIB
	xBspxEhLq15vgqdmyw55KmYM1AvT/wzdlHdPvP56Vjbfszyh5d53NPYCmmU8BSuha0900MwlOAK
	P5lJzFsjfdIKymnhxBuhTXakGqdseXtXLMQiNwC4uYWkcneDrDtxVGSQPKxTnaAjCj942+/Js2V
	IF+5W8/k9uEFOgL8FkKorFn29S2ARCUYj4HxO8eQD0quXd1+S/b+mUNsTFkNrYth2M/aupR5wnA
	eFro6P4p0VBxys25yY0Ihigljo4bUALS2qbSqtDESeoNLxk5CH3Y
X-Received: by 2002:a05:7023:c9da:10b0:1b5:877b:4894 with SMTP id a92af1059eb24-1b8eca8e842mr2153356c88.14.1797429933928;
        Wed, 16 Dec 2026 06:05:33 -0800 (PST)
Received: from [192.168.231.1] ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm11275240c88.11.2026.12.16.06.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:33 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Kuniyuki Iwashima <kuniyu@google.com>, Hangbin Liu <hangbin.liu@linux.dev>,
 ipsec@lists.linux.dev
Subject:
 Re: [PATCH net v3 0/5] net: close dst device lifetime gaps during unregister
Date: Wed, 16 Dec 2026 22:05:27 +0800
Message-ID: <179742992742.39672.15088390370750462673@gmail.com>
In-Reply-To: <179742910287.3294.10235103987296423758@kernel.org>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
 <179742910287.3294.10235103987296423758@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

The IPv4 and IPv6 confirm_neigh races (patches 2 and 3) were found by an
AI-assisted source audit.  Delay-assisted KASAN runs on the exact v7.4-rc3
commit reproduced both bugs with these reports:

  BUG: KASAN: slab-use-after-free in ipv4_confirm_neigh+0xcc8/0xce0
  BUG: KASAN: slab-use-after-free in ip6_confirm_neigh+0x6a7/0xbd0

The delay was debug-only window amplification and is not part of this
series.

The XFRM no-policy race (patch 5) was identified during follow-up review.
On a v7.4-rc2 net-next KASAN kernel, a reproducer which repeatedly deleted
and recreated a dummy interface triggered a KASAN use-after-free in
xfrm_lookup_with_ifid() in 3 of 3 runs.

The late teardown grace-period placement (patch 1) and the IPv6 neighbour
lookup gap (patch 4) came from review/source inspection.  Those two windows
have not been triggered independently at runtime.

For v3, the complete five-patch series also passed a targeted QEMU stress
test with 100 iterations each of the IPv4 neighbour, IPv6 neighbour, XFRM
no-policy, and device-unregister churn paths, with no BUG, WARNING, KASAN,
Oops, panic, use-after-free, or RCU-stall signature.  That clean stress run
is validation of the fixed series, not proof that patches 1 and 4 were
independently reproduced.

Regards,
Zhou Qiuyue
