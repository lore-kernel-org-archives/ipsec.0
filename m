Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717489;
	b=i1ScpL0V41auV0DnmgHxRCUsGzq59yzhkGX+jVOUsRE7/8M+HLig1U76idIr8G8JYURt
	 XnuNoCp9Zq7qibDXsdFvC8cZOyv9jUQirmuyAT7pzE3sS8xwDTnh7M7PcvlduKJXWJZ2R
	 8Dh/j+rNu+w15rJtNVwJHdSWPm7F6VlrzF3pUah+lFoq1yAi13cboA1RcKSACHsyBkv0H
	 JBo9YUv5K9IVG22U80/HakHzXI+iuaF4aSkOIHc3ZFglfFp4Q4LmVENIInmRBGGIonM1F
	 Qqd4c8Uimq73MvI7fulktdx0C4+LTBvxLLkiDUsyA4ugodWk07r9JyGGQ7RPNcGK35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIGi2FmDC5STb6akwZ2400zot7V5jI2t9/qfwoONURE=;
	b=IbGkMQ6c9YhhtvoIHrDspep91ZtYdemzpOYLa3gBFhXiXNnqzyTjlNCfLgjbt1Vd/wop
	 rad7GeD57aKX3dpqz5t0JCK3pialxw134Xyo6GNqhze+vg4llXYkNeJZGwH9kgE+SRayF
	 qDWrSroaMn8YGJww6NUO3EttGLUxz60u7jKz+sLYxI5dQNxm9FdlvDlwOvAiJYXLZT/sG
	 0GJ+0OMod5YO1KZjf6Rc0uPCldhn2Z3CohSqYHW0J1LMm7EZVISMQ5VyfOW6Ti15O2TSh
	 n92rkeKFSeZLWKufRW8k9Hang+u3XrBIY1ltRGFwv1u2UoTTY3I/H4Ru6ZiModdpBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edictum.ai;
	spf=pass smtp.mailfrom=edictum.ai;
	dkim=pass header.d=edictum.ai header.i=@edictum.ai header.a=rsa-sha256 header.s=google header.b=ZYOonliY;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014BD606A31F
	for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 11:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 014BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=edictum.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edictum.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edictum.ai header.i=@edictum.ai header.a=rsa-sha256 header.s=google header.b=ZYOonliY
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so6859490f8f.2
        for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 03:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edictum.ai; s=google; t=1798717487; x=1799322287; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIGi2FmDC5STb6akwZ2400zot7V5jI2t9/qfwoONURE=;
        b=ZYOonliYy0Q7ePAt7KP2Xj/ILwvSG3cM1IEGahf5JzF+5V1UsdOQRw30Q50MTYQuyJ
         zFmVy4Dk7P27kfXicYibZ/DcAXbta31LZ9TJgW+TZbvkT0YGJ4/1xGq3RM5+3zKUGiMJ
         AD0mpxH5eWvMCR/fcB2LB88nqyX9NATrnIMQxSjRyTw3NmTe+Qovx0DgNSx8vp71+ut8
         p3V54ZxY1qDorVlUFybFXlIWL2U9n98rSK70sOBdsMxvuh+YhEyI8ekfKfSPVKtk3bvk
         vTis5Mx2wZYicTjLUC10zIxtIOiHb91Ehh7p6+yhzNpF6/Q31SKATUcktW/GkWD27xEV
         j6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717487; x=1799322287;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIGi2FmDC5STb6akwZ2400zot7V5jI2t9/qfwoONURE=;
        b=rTl798JXNiIntuUltyaep9ZehnVPkcBC2Z9a/eNk9JeF/mz4diiI3H1dB84Fddl0nq
         Tq9EPfEaoVdnYWrhWDLxs1xujSOqCq6ep5PsKsznHCOk6KbaNLT8kkG28cqoopzzdqoC
         Vud2cVax+TXwpgucYz/5IPeg/BDF/T/Y1xp8IqApXynZsp4zpzUwxqf61y3rfy1c9vaG
         d2nVU0w02Plxl1gen+D3DOIKmiek5BXIVFgThnSqB5snM/rUiCQkeTTkLOw8NZ4V2sRQ
         cSJbGCune1Jpjl3nD48AiW9HY2adhkyxUyzzr78DasJUveUnQyHZ5BcKUNUMfRjN0ZsW
         vNpg==
X-Forwarded-Encrypted: i=1; AL+hErFyJ8E5VxN8s805B/qf1fTh8N5X+ui81RRd5vMvlOnylacZurbPgK5K9a2hZvB+7ZR+jajmiw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEWz2VE9XcDStZDE/854ERBUpK9FIOo+C1xeWVZ7KBcHcAtXhil
	FrxQLO/TPEGZF9XZ8zYAErHoAB03c9+f8dI02hr0UozOrJkWOY9qtpedIC1nFfH4KZGA
X-Gm-Gg: AZFdTZcH+iN6dHApTypNixFs0EATN3fs6f7odd6DBUA/XZVC6cJFEs99lNe9HmB9jry
	nv1HKAKNYvbpwZFsG6utNlCkubPef6xtHXmqA2Qw3T0dZ98PzVkzaImG3jV7fhYTEgqs7QOpTDp
	kt3WoCITgB4Lj5RxfUe+LGRKW1qE9O4Dv7G97nfTtzTsruXm1jRaRk2pdW60Thmr0S2xmh1hOzC
	CEU8HrRhhGA2YUZAj5/5TO2yBnQOL/0TgtHRGGbfiVMfozNZZYEH6OHXI60DvKFhXxgxjDcjqVx
	wceQ6QbIA1tVTpWuh+EG4pTQVAOnQ2kfwxLN52hKThMJGCclaeccX/C54irg/0mxHzsXQQ37kk7
	tOlhr7d71t9aCd6A6dHi6UXm70H8qh0C6SuNRZYeH+ZuF0/eDIOexOn6HxJUqJWze/EC4atYBrv
	hx2IKJ59vlFlc/iZS8qCJIYTRQfOBHY+9ahJxmxRoR+1ufG6XQawydk9pFoIanvErnX8WMfRfOp
	cwe/JyrWV6xoYOwuX/1oddU9d2TfiLG03J1gRHW2tR4FQBdyDf1F3kpHjPIWqjuwpUUM5k94Rhk
	t+2obiRzpeX5LeTwbrf5i8hjrcuS9vmwO9PiyxwSs0CY3TYloTGlNtwVBm3flmeWiX0ViOEP2/h
	SdImA
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4f00e1d850fmr44238402f8f.55.1798717487454;
        Thu, 31 Dec 2026 03:44:47 -0800 (PST)
Received: from localhost.localdomain ([2a02:8308:7183:4d00:b590:9d56:fa51:7361])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm59301330f8f.8.2026.12.31.03.44.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 03:44:47 -0800 (PST)
From: Arnold Cartagena <arnold@edictum.ai>
To: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net
Cc: edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: espintcp: release non-full sockets with sock_gen_put()
Date: Thu, 31 Dec 2026 12:44:44 +0100
Message-ID: <20261231114444.2825-1-arnold@edictum.ai>
X-Mailer: git-send-email 2.54.0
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

esp_find_tcp_sk() and esp6_find_tcp_sk() look up the TCP socket of an
espintcp state in the established hash table. That table also holds
TIME_WAIT and request sockets, which are smaller than struct sock.

These do not use the espintcp proto, so they take the error path, which
releases the lookup reference with sock_put(). For a TIME_WAIT socket,
the timewait timer can drop the other references in the meantime and
leave this as the last one. sock_put() then calls sk_free(), which
updates sk_wmem_alloc, a struct sock field that lies outside the
smaller TIME_WAIT object.

With KASAN and a delay added after the lookup to widen the race:

  BUG: KASAN: slab-use-after-free in sk_free+0x22/0x60
  Write of size 4
   sk_free
   esp_find_tcp_sk
   esp_output_head
   esp_output
   xfrm_output_resume

The IPv6 test reported slab-use-after-free and slab-out-of-bounds in
sk_free(). With sock_gen_put() selected in the same instrumented kernel
and the same delay, neither test reported KASAN errors, although the
instrumentation saw a TIME_WAIT reference count of one just before the
release 37 times on IPv4 and 31 times on IPv6.

With the delay off and the instrumentation kept, the IPv4 and IPv6 tests
each completed 3056 connections without a KASAN report. A reference
count of one was seen once, on IPv6. Request sockets were not tested.

Use sock_gen_put(), which handles all three kinds of socket. Commit
f920436a4429 ("net: use sock_gen_put() when sk_state is TCP_TIME_WAIT")
fixed the same mistake in the TCP GRO code.

The bug was pointed out by the Sashiko AI review of another patch. An
AI assistant was used to check it, to write and run the test, and to
draft the change and this description.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Fixes: 26333c37fc28 ("xfrm: add IPv6 support for espintcp")
Link: https://lore.kernel.org/r/179369310134.488856.11660609562678130680@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Arnold Cartagena <arnold@edictum.ai>
---
Testing:
- The results in the changelog are from net.git commit a522a9955927 with
  a test-only delay and switch added.
- This exact patch, on net.git commit 32e1a480465c with KASAN: ESP in TCP
  traffic over IPv4 and IPv6 passed with no loss and no kernel warnings.
- Selftests on the same kernel: net/xfrm_state.sh, net/xfrm_policy.sh,
  net/xfrm_policy_add_speed.sh and net/vrf-xfrm-tests.sh pass.
- allmodconfig and allyesconfig build with W=1 and add no warnings in
  esp4.c or esp6.c. CONFIG_WERROR was off, because W=1 warnings in
  samples/trace_events stop the build otherwise.
A reproducer is available privately to maintainers.

 net/ipv4/esp4.c | 2 +-
 net/ipv6/esp6.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 111bea0bd..0ae261217 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -141,7 +141,7 @@ static struct sock *esp_find_tcp_sk(struct xfrm_state *x)
 		return ERR_PTR(-ENOENT);
 
 	if (!tcp_is_ulp_esp(sk)) {
-		sock_put(sk);
+		sock_gen_put(sk);
 		return ERR_PTR(-EINVAL);
 	}
 
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index b287c807b..5fa35cebb 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -158,7 +158,7 @@ static struct sock *esp6_find_tcp_sk(struct xfrm_state *x)
 		return ERR_PTR(-ENOENT);
 
 	if (!tcp_is_ulp_esp(sk)) {
-		sock_put(sk);
+		sock_gen_put(sk);
 		return ERR_PTR(-EINVAL);
 	}
 
-- 
2.53.0

