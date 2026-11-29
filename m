Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917652;
	b=TWdy9839sU/hJFf03LA6R+N8DMSZKuO92C7+P6MV+rhmZKPZQZjua390Oe5Np4B7FDF2
	 4IMOofmUjlNh6tGqXb+a3Wz30GLPs+BB2hrfqHSwnDH9IvldfNBDL6RtO5SRc9eKgJ529
	 cpYkHm8bbDoyDdnkbY9k0Kb3NHyX+1puNleEcnPF1UFhw/yjaIg6FAvOp2HRTWpHqQvtD
	 hr0R2c59zVm0NfrKS2TBzMXgdUrn/qJlyoeJHQaOdrw4xUy22wK6Rqj+sLNk/VdX2eaXl
	 eMnv+NTdeyJ09vNTxo55qzou9Qe7bkNsjdPcqIAciKJcY+Gq4Ci7yZhwDv14ZQsZDRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
	b=aeWo+x8UpOncCNIO0Bwj4e5OUvFrwq/1RTyVSImo0xSvp7kMtPZNTY5sDVlrK3Zt+Y86
	 ulpH0zEsgX1N3p4dc9IsV17g+waZggDzuPnZgGuiG1K4eeo/nI3XeMRtrqVVUh2VUm2Oy
	 pyQ/4/gnPQtv063n40vMGD3K+/aVom2ID/qZ1aQI9wlEotm41Jk8fgIvemAAr06X10uVz
	 xsvXxiVz6VxZDU/Vu2ipdoTwGuhxw4Rw8zfluM2g37jhhzNhDzsyrLRVs2hhjMToVKnAN
	 9A3LkZ2hTr/myYUWwfb4NnbuaGqYozJ3gZxkJS9VbwUvELYiQTvlNXLEFeKD44we1Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SsHGXUD2;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7362D606A324
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 02:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7362D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SsHGXUD2
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-93f269e335eso1081840585a.3
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 18:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795917650; x=1796522450; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
        b=SsHGXUD22QmRu8ImdkdiYlcjLhwc1CLlrnx7ivnjT45pDq74fWlvYO7ey5LmdCUOn1
         1JKq6pEdH4sVkI5LD2dnaEv/uVJUCYSQ5fjFVpzrmsv2hyHOyHK92BQVw38+kg0SeGJ1
         mEDW1Sst2sMchXHoOr6uWqY/Zz/Whzk5z0kXEcGnVmG9pCihRWNZS+RpYMm0wyPAkSex
         vEPycZ+Sch/sfBZ5na41w1VdghbGVGy6jcGrsk/Qc+cHkUCmnN+IhTDIIkcGPXvtcFf4
         6kwp9/HgtivfSnFi4C5O9+N7zWRbITlDU8F0O0oK6cR8cQFgMi1aE5OyBbmUSIQYb5vj
         BXoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795917650; x=1796522450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
        b=Gl4whcNXM1a0o21HoAeZk60ISa6FZbWqG8VXUHr0jx7jTUPaeUblCICpie/nM94S05
         05Agv6AOhweC8+17WTyeb0LLxBwmKZox/DAAFKFvPKHPHZsjXK4FBf4CLc7qc/hCYrLj
         vVaweoNakBaVwQO0Z2JCp4FkEKj1Mc2Z4zcpMGNVy89tZmsh19OAjDpmM1Jtuuihycll
         IT/kz2F+loE7Dhyes00Yq5xps+RkrcVUPSor03jjkUcbzKlizS4WNmP4YBI5pFsseyuW
         9/rNZbPG+u3gy+IYqGulaI+gudjqynOwmFNZVD+XmsZRIG57UZ1/w6bdFmx1xlGXvq/z
         xGig==
X-Forwarded-Encrypted: i=1; AL+hErHAr8VE7pprJCaAuoqa4tP2r3+96ZmrgJv+CSW3IFWdVM4Cu2hhotVOoOw0Z82nb2JkA3B8Nw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Hi0jPlorgnPgbxN5BtTlZfIqIE//H76Uc4XXbLomTLeyDWAH7
	Br4pI/lCFG923gyltsP6D/yT5zWFBmlf6DGKWlpQeouxzwbJW5n2FXIPqaDN18HqzrZcqg3D0zp
	gFoU5D4LO33HsSmrbniDFPZAt/syeJv/Ijc+ldHqnTaywBpzbS1gc
X-Gm-Gg: AZFdTZcfb+Oq0oRO6Vy32dGpGmr5bcZAhWFLpW9pKrrwWBN3Zqu8QNJt8+nFuiYQrz5
	DKa894Q64FUcPlTfI7ZjXysozAQBDSKIU/ORSKI32jdI65QF6PKG/c0eyj/mh65OeVGlG3Xeg28
	IpmHzuo1al3PqiMPlwNsuEjqZrwc2nqr3bi1ua/c1cE9gee/bAEFcJDRGEoG5qh7IrMWk31YKh9
	jQUK518WfNiiv85DZLE2PgnrPRufHltmix8z+bthtjdg+DRBT/IzNGEWIBlD05bZviCKgT8OOpt
	cBatbAz7IJodchlb6/OzO85/KjIg38cr1bsnuCNHYdLwro0MY1+w17hR/5ThwMeSQ5DaQun0piW
	2MqwvvIs/srssjhuheCMx9elC0us=
X-Received: by 2002:a05:620a:3185:b0:93e:94a4:a97d with SMTP id af79cd13be357-949ba683204mr5328846785a.0.1795917650121;
        Sat, 28 Nov 2026 18:00:50 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3de1c9sm246959985a.17.2026.11.28.18.00.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 18:00:50 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>
Subject: [PATCH ipsec 0/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
Date: Sat, 28 Nov 2026 19:00:42 -0700
Message-ID: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

1/2 makes the inner packets that share the outer packet's page fragments
pay for them in truesize. Without it, any sender whose large packets
cross the tunnel can trip a WARN in skb_try_coalesce() on the receiver,
and receive queues hold more than they are charged for. 2/2 adds a
selftest.

Andrii Tereshchenko (2):
  xfrm: iptfs: charge shared fragments to the inner packet's truesize
  selftests: net: test the truesize of IP-TFS inner packets

 MAINTAINERS                                   |   1 +
 net/xfrm/xfrm_iptfs.c                         |   8 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/config            |   2 +
 .../selftests/net/xfrm_iptfs_truesize.c       | 297 ++++++++++++++++++
 .../selftests/net/xfrm_iptfs_truesize.sh      | 135 ++++++++
 7 files changed, 446 insertions(+)
 create mode 100644 tools/testing/selftests/net/xfrm_iptfs_truesize.c
 create mode 100755 tools/testing/selftests/net/xfrm_iptfs_truesize.sh


base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

