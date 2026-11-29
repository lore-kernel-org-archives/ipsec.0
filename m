Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927817;
	b=4rtgfz+mOd/ETJpPpWXtRaTP9LuXQkGC86OshkVcq0LXsKyXIRNouevwmJgGQ6hWs/Vi
	 u0NgRupL71MJA2wnW3mHZoMmFIYSj497A+pX8EWVVWHLOV+DNN/8BgqxTya6JxdeJAvMx
	 9qy7FQvtHO2i/7DjzSoZmo+y39YezmwbzKD0akXyIuXatBfXWkKd4H+jBr5WPsXKR9SlG
	 ZLv6KR3bvv6JBe9CqTQUTEJ0KE441OmnLu90EHxrcUWpCMXihtqdqcyoRNEwRsvZW2gkk
	 fjLXbrVLEuToDKKBUchbtN37N91FQFDE0y+ZhGag4ymG6D8IF26LQuKiW5HscbTuLUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
	b=fcQj4XAjbMW6U8ManUpsZi62IMjaJ3OSXL53VxDgHooZKxnTa6mYkAH9sL6j6wMNdFEp
	 UTP5CVgL3CQcr8/XwLxCtOMxs6D1bGGGRiQGPUlVY/cxRKDq5QQw9VaopAptJi2t08bBw
	 zJOfWI69K921FzWzJKHpjjae5D5eipzrfkM5+QHGZ8gJpHyOWVMRcF1SbCvfS3XKfGG0h
	 NE8y9T/Q5ZNPbEi1vUSsG31Ey4D7NTmJjC99VPlBaQ5fdQhpivUCTzLNCOcIeZM8O0vGC
	 cuX3xxdNUJfPxtlyzSxVgL7dorEBtTtec1WWgW2nGDQ76ZIVN2Re9Nywr0mQQtTuQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b="F/sE/QB7";
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77C6606A324
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 04:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77C6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=F/sE/QB7
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38431138772so12419913eec.1
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927816; x=1796532616; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=F/sE/QB7OlQl8KqbcbdJiwv/FeNBqDcfX21BkI+cwGaxdnhXsev4Ja947gq6kPpVES
         fbZPtLTHZRlzXo43404NW4IXJo9Uo6kyLoyQO/cwOUWYF19SDahW9V933DTgXbRHTivE
         Ye71/p1e+P1UV7LD+ltckkWKWRMIa7dNpo9iJOtMC55dfqDY7vFEn0tcpa9Imi0LMs3y
         h6H9aFPrIeOU1sjbKmHtwV6C+mgAVmPijiP8YsiTQCSCqL8D19mjx9mp9Ls9OKzb++PH
         JWHuJ5PVxaoSt4q5fowS8btSxL9mPUV6pBPJkAOh6MrDJ+tNr9jxC6GdNp6yyj4kkK9W
         ePEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927816; x=1796532616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=GKetYGp4F6DfJNldkfovp54M1EErccRDuX8pgzYuY7xft+uvHP1TOZ2zbEQFqvVp5U
         +zQeV3q2jqIZRt4eXFImUdIALrMxh3l6BR3rwGyQWL5D7EfVrmAI1Rs2jlbPEO5/el5Z
         IZMR5uf39U5d95AonM0BePvYJNM3AFaGOfrRcCGQLBN0sGAUGiLTA3eEx6cIAvsDMsw8
         NR6mBOryLnlGxUd9Z/CJe26YzIt5RbF0FgycHTIiw7xZo5UIwwymzedC/MOYg6AWKFBb
         CxEOqgGvkLvVk4anuHrD4kcaXVRrMf2OaNkg77VSah3VHZv8nsJqZAzSTSszlVZpbQTS
         jbXw==
X-Forwarded-Encrypted: i=1; AL+hErH9Hl0dxPnlD8O/8BDYC/gnj3yfP4i7KHFO6BnbdB/KrhEfZ8VYhNYZ/J3EdlAbjxkASofNXA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+2X3ag5wJtJxqQqy5WwXygrP/XECUifQkjWWsgAOxP+jAEz8HO
	DJowHmYP27ZGVMN1KRBpxsu2J4EMoJjDK4zSO/j3YRMnjKpmnf2Oi2S6YBAjTcm5VcRdfZ4lhSV
	HRWT+9SKyhiOWhve9wcxqgRco8rTk2j6ywMham18f3UELcwOn/J8y
X-Gm-Gg: AZFdTZcUaYkHxbTSyH7n5WXozI+fSUqpKwqKZcoRT0H90NsVu/Bd7ItYNpjt8BE2CXx
	4tr3A6iPsbHCtxY7S6k1dNimQh3h6LVfqBKjCAGoXk9EEmowYRhfRp7SLs6lsZiYe1GirnWDC2z
	dqf/cjMf+7QBvVO8J4IMDD1sP/FzwZgGyza7IW4Dt+/Fcq/e+FHSH4oLTUCKSfQRYejm0YoQkXj
	ky7OPu97T1qHUymZLWr7Fe04M8cc9QfXnISlMS+jSV7YwpnoPd22kXPbuHJbMbd35xNayca+LP0
	viU/JCznq6jo2JoLNFuSOy740mZbKQDkNEBy6X0HXpHZfMhTbfthnH+92zEA51e900szAXES2sa
	Lmw8ut24nbjY1YHC2+jC3xhkiT3A=
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr27216705eec.32.1795927815999;
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 0/3] xfrm: iptfs: fix the outer packet size arithmetic
Date: Sat, 28 Nov 2026 21:50:08 -0700
Message-ID: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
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

Three bugs in how IP-TFS sizes its outer packets:

1/3 the inner MTU wraps around when the SA's overhead exceeds the path
    MTU; with ESP offload an unprivileged user can panic the kernel.
2/3 ESP pads the IP-TFS header that the inner MTU leaves out, so full
    outer packets of AES-CBC SAs exceed the MTU and are dropped.
3/3 pkt_size leaves out ESP's padding, trailer and ICV, and is not
    converted again when the SA is migrated.

All three were found by an AI code review agent and reproduced on
ipsec master in KVM guests; each patch says how it was tested. 1/3 was
reported privately to the IPsec maintainers and security@kernel.org on
2026-11-20. A selftest for all three follows once 1/3 is in the
stable trees.

Andrii Tereshchenko

Andrii Tereshchenko (3):
  xfrm: iptfs: don't let the inner MTU wrap around
  xfrm: iptfs: count the IP-TFS header in the ESP padding
  xfrm: iptfs: keep outer packets within pkt_size

 net/xfrm/xfrm_iptfs.c | 50 +++++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 18 deletions(-)


base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

