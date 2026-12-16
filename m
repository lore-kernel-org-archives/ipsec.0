Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429026;
	b=miPR8mw3Q77uRlHRByKVLmTk5P/2m1uNN7HNbvKzLCtbEAN2psYEHRc9UXkzYYc/bUCP
	 CaeMV+DOH1+xuA9hC51YkLuebUAYlP66mTfdOoD324WhXPeWAdaeMV1gq3je0fgoax70F
	 zpet3xGS2v8Ym+/rAYCxrye3sZPNVXZUty51jjSPRf7LwQqLc+OXA9WUQ8dfb8XcTrJnS
	 7Jo5zcH/VWREuDZKMA2jPRCwDeiEKG5S8wVW9cOO2lSdpPYjsSeQ7YVHzFE+w+/p5/XNb
	 qc02EO0Z8suoaCmTrY42btrE0BvGSAzsO+PyEijRUTL37weqG1UaSgpP1GVK7eUnJkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=byAQlsupzlBLEzx6E5+PZpo67y83KE0yDTfS6e11GWI=;
	b=aA1zDmwiLpfxd74UtofpKBHv+d7aBKVIyPcLeejdZHnXv8NGgB2b+UGKao+SNTvzV+AA
	 PnOOVNnlM2HQ04Qn84gy0qT4Tq9oGVQzRk6luLHpKonD84OTx4QOH5JW+qWIWcEo6Za//
	 P7Frlee9VbhmZXtyqTa28X0yVO9EXGW6Q9Q43oUEzZ4vmP67t/uYJf3emUcJqovq13jwu
	 vemG2AWjncvRN/N0iYN6dxgtNzIiyYOKE29RuMqchLMFy6h+VugT0enV87TuOa8MIk3TF
	 2ZulBFjbNVDJNcKdSp1cfFl9MvnzoXDZ9p09x6LFcsSPptdxIv+dDVIhe5cGbWCC/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSb6IzsP;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA35606A320
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA35606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSb6IzsP
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso818537eec.1
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429024; x=1798033824; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=byAQlsupzlBLEzx6E5+PZpo67y83KE0yDTfS6e11GWI=;
        b=GSb6IzsP0cfyWqYbcEIe93/iNZxLKYIpyBvAeFEuCYCqMsrWrfAahvh3LmhojF21TH
         moUp4KcoRWQRXJGJCDQISOBqBNVWOuvTqNGcstxvANmR+qYWIviYirkDRZDKux2Qk8bS
         N4TPFdTDGU5BnJs8us0TgEJksuiISl7gi2LgtD5DyPvw8j4tH2iZFW8X6DJ9YwmPAL6r
         GM3LFujsOorw1nzOFdSoPtbRIqlupuRxGobUCfolmbp1cAAtT47+X7ZSPuIqBxOWzPPN
         4ADIwKM56aWr6kQVOVBY/wxTSp61vRLThgGdIAnlF3/PlKPIBOuYtGE6qyZ+rJPva6wM
         jjrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429024; x=1798033824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=byAQlsupzlBLEzx6E5+PZpo67y83KE0yDTfS6e11GWI=;
        b=InzgqiR1JhCkvuJ1UpyoBL4niipwe2OvZGzIZgPNgCSKQPbee+IQhBywvfHt3iYlyW
         F92ZPNGMhFs3O1D/L/MwBOxSX4T83laKzUidOHju2DGtDz8rXiBKWeNrW2UH4E1yUn1D
         m4m1cZx0+IpiPakBTON0JP2oTmM0fuaIrmzxFal0XPrd0sgQVsQUz6kmAwhvC5ro8P2D
         LQONT6DR/X5S6NlcB7Jxu7Hy10lQu1werEx2xgHNCBGJliETu2W5KuG6vBNmzw+jNefh
         Ci3L9+epcniU+bJ/mJSwaCurRynT9LVy+G3RRNZfMWQSNc9rWOqdqTi0QOZxgb71d2nW
         HAkA==
X-Forwarded-Encrypted: i=1; AL+hErHqE4UIe9DRBUUJWU626Huf11gBKY44WmbCdeotz2AlPNkY80VgnLrkr6yv8IYQperrcHwSkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHui4rRZxXWdYtGEDTBGxBlqPZPDbjh0463A7AuOuSElkMrCZIO
	t9dFgsbknru4U0ZSo6YRYi5QC5gJLQIIsjnwcU73hiM0DIEOkFN854vj
X-Gm-Gg: AZFdTZciSzZMv386ZCVWiD13fPAHwjni0Hyoq4ybtfsYj1hHnA57wP5ZyqNirVf2mn+
	OVk+g0+ix2FDiav5sEhFf+HMX+GmEIERndkv/kv3SVZ94dIYmxInaXaNfWmNWc+cjPZaKBnkJye
	F8N0BcglF9eNEKu7z0V/EZdgj6c/BsrYs+pEuLr6GcsWXFBjB9MOT+O56oE4WqA8GJT4/BlI+/V
	j6anXdWbgoktllhtQ3QqCZ4LhUNS/tWtfdUItrNZLFbAZXgXEBfsz/WQijosXIU/KcECCXT5E/2
	H++NXmPotAxL5lIT8zDGZ+bk1EIs+h52IIokbpWIkLbsDLpAYr3ydIjTithLpthdjnzc6F8/4Ck
	PPVjg8U/kCEhFefMEKMmTc2pJpTN7aYzsoYNTayEeSP49oE9DiBYKwUb0qJEz+NIhQq9bw0UjrS
	CqpMvfbYHQRVrXkBluJG/6ulq7VJx1wd8PVV28+B/p7gbdVYqlNoVqJ+mkp0lITWDtOxl54livC
	ts50eWYlAl7yCAXxvX2Cbiv1mxzmGqXDN4HGT2GazOK/sBaQckI14fxIuu47xo1soxpky76QVtf
	ckFX9cZl8HTdtioZpWnPfhFoe+3vQS22V8rdo6DB5qX6GCTwA5W0FAU=
X-Received: by 2002:a05:7301:5f85:b0:386:b089:3520 with SMTP id 5a478bee46e88-38a546493b9mr3848480eec.19.1797429023968;
        Wed, 16 Dec 2026 05:50:23 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:23 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	ipsec@lists.linux.dev
Subject: [PATCH net v3 0/5] net: close dst device lifetime gaps during unregister
Date: Wed, 16 Dec 2026 21:50:12 +0800
Message-ID: <20261216135017.742-1-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Route flushing replaces dst device pointers and releases the old net_device,
but several readers can retain the old pointer until after the device's final
reference is observed. v2 placed the grace period too early, before those late
callbacks and readers were guaranteed to finish.

Move the grace period to immediately after netdev_wait_allrefs_any() observes
the final reference, recheck the count, and make the identified IPv4, IPv6,
and XFRM accessors participate in that grace period with RCU read-side
critical sections.

Changes in v3:
 - move synchronize_net() after the final-reference wait
 - recheck the device refcount after the grace period
 - include the XFRM reader in the same series
 - leave the incomplete IPv4 output-interface patch out of the series
 - rebase on d74658b96e25068f71203c4be3d2c2c827f8b10c

The five patches apply sequentially to the recorded base, pass strict
checkpatch with no warnings or errors, and build in a W=1 kernel. A targeted
QEMU test passed 100 iterations of the IPv4, IPv6, XFRM, and device-unregister
churn paths without a kernel fault signature. This is an AI-assisted revision.
The author directed that their DCO sign-off be added. Submission recipients
were refreshed against current MAINTAINERS data and the prior public threads.

Zhou Qiuyue (5):
  net: core: wait for late dst device RCU readers
  ipv4: route: protect confirm_neigh device access
  ipv6: route: protect confirm_neigh device access
  ipv6: route: protect neighbour lookup device access
  xfrm: use RCU when reading the original dst device

 net/core/dev.c         |  3 +++
 net/ipv4/route.c       | 12 +++++++++---
 net/ipv6/route.c       | 21 +++++++++++++++------
 net/xfrm/xfrm_policy.c | 11 +++++++++--
 4 files changed, 36 insertions(+), 11 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1.windows.1

