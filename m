Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583151;
	b=Gag76MYZgZymy93Z18l+Zu2eyVsqL0ScXe++DjRT9e+ME6ZXNApoTzhZpdf6fJuCwHWD
	 sQx4NXlPCiWoLTotTCnO21yui2SPRvGIgTRXXFspgFJNAoXKKQNrhgomDL4Imq2sZ1EnP
	 vU8sF1gtrD3FO+WISc7XssnoW/UxPKilxyw29MaOkjn/AMExk/AeHLf4pgWsejz1IMw/2
	 sO/bs1LTb8YsatsuJw8KB2qscaCo5PRGG9RFuNi50Pnl3Yn/MCESn7uzJ2Il9B5Acwv/w
	 92gIfzTj/YjtXCwC+HU2BAaFx8erawwmpeM4Mi4vzcjQowbgNvpb4xLh3fjD5q9tBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
	b=1DTe3knLif2KkwC3lwY9RI3uth40cMv/EJD4dW4WFi0ltZSfP9m+0FVCq14noFv4ifnW
	 roqx9bvBqlIn7kQkmYkDVckq61d2Jhgw05GydY38wHWN2LIz47154In83vR1uO77yPofc
	 ovlccLX+DP7fsDP9dCBikuVwAYdJb0GypcdQz0Ej5eXfT5PjjezjQ41KPqZWFq3Ey6Mct
	 GBgkfP8I9jvcRpKTMB+ndTTUopbbCVt9N4Z87aJdfLauE3Bu2a7kepUN+ZMlxFpgmS7IO
	 wjSIuNxvkFw9QTgmvm8Dr5T0vkXXMj6srWtDhMNe3kDd5Yr3A9ukcmyUbdHhbfIJjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU36f5eS;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A65606A682
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 22:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A65606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU36f5eS
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so41084685e9.2
        for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 14:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583149; x=1799187949; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
        b=xU36f5eS513W92t01kzRsYb1/XlW8gcc7DIza1ctXHncO1wD7p6T3iW3/3gwg2Pse/
         B2okdhJNaJzZ1C7Ia6BPtT4jzuMJVrM0w6aJh7AQA7mr/Hlpq/p1L7SGrErwe86TFvNK
         OikpCKI/+lk1FH0Qw7QL55p2N1bLXx8pQ4Fv6dIwY8b/lSf8fwFs2p/6DhQBiNBqzD0K
         ZcbUnQT6IS6jCLq2thPEcX4Acz4Em7JlPjeb+XpNG5q8DTegSHozQOCOM0ja9ccYiF11
         KceeEJTHjhahLaj56PnhSyv8cS4jcAKf/TeoecgFysvXwvaIw1DA+yd+cbZDvT2vgi22
         cWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583149; x=1799187949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
        b=UzCoAUkbFObxzTq5DWtmzekthYDHwdIszPcgOPLfroPOcFAUxhp9FFnls+Irp2sQp6
         j/UI/1lFDuZpM1rOWtAFaZcS5hyWTuLgbyyc22eqykeo4op2FewsCUp9wEtsKdfn9WKf
         uxnxGfASgjkAHGfV9EulwUlhMXIhN4wD3WKF7SDax3Yy/wdY3SZYJQt5qF4A7HRIJpnH
         UT7UvXzjnkFRlJwAKBmmkmlsSMhUO04krwP9gRPZaZkeciVwu3/7hhVv5i1TR8ToP63w
         1ZO8vvAdAnNsXae2jEBxHvP1KU40QkZ869ZBCQg6l03jspA6ddedFJXAOPHkVRl79uyZ
         8p8A==
X-Forwarded-Encrypted: i=1; AL+hErHpr7RVEOLN0skAs3IATvJdzToDH/JVTTAS4R++iXKdfYGIL6vrvVjXMnmpEj5i2H0ldmlcmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHMGx6PfaNq89z4dgB6c1r7NCsF4LWrqaTfnrwMdURTCXrCgIt
	QnB8uT7T1U7cB6xjKkIysXFB4sV64mmyruQYYNNxMiuvfpqxNA8zUc4E
X-Gm-Gg: AZFdTZeuvoHNtaR/bWX0+J7zzRk9o0Ju1p6qJbLRzdT/A9rqEIIOX+2oqSGLO8SiSnz
	AgwZo9ruK0w/zWA8/o9Leub1SgREGMezEKc9Z8hAzRQSgNgVNCN7BIKsQ5HuhivVKn4YoqlBAzG
	+cRzmUhb1CclhOm1EobarG4BNc5oHItvMiTZXho1XULxDh8bEIYdCqGnbX+AbpbKg0Hrimi9iKy
	JKvi2Y4ar+YVYJUk4elKRPJ+S4qDwwfnhcQIAX9u3A/bGsmh5CIaIdQqvx08ezbGxkOmT1OYiSt
	m3n9QghxuYUdelyEsnWqVfE5gf68NWvCm6VgJyAWyeNUEwGgpdhZZ8fbcgfub+6rtsWD4ceQd19
	ej2SEqSXQwHR9AWab/GyiPVsj0k+X/jhp/F6c/hmCdfL638ZY88YKpVpEAOcGwzbPL8lL4NplB8
	6/G/OImuBXSqXBPCa+HVRIs0bxhhLIqFE4tLG0kGxn1JUX2G584pi7Nbf1YlwE1sIM0x7AHSVfO
	vmiQkRjG0cV9s9TfSe7cWOthpF12l2yZvzOu4QmNDF7LjV/OEqIE5lLxriIbodz9Mud/wzNVGRq
	FGGYIMxREt/Dq5gLR85HEG27qjifJEbhK1QOxQnhg7CRcd9yBqUGUf0DNSME7J0wf+GqCYJRQW+
	A9WSOwfFHt1wygnGWPSe9H25pE8++2qeL6mQ=
X-Received: by 2002:a05:600c:34d6:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdcf8bec9bmr385580735e9.12.1798583148971;
        Tue, 29 Dec 2026 14:25:48 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm695122625e9.11.2026.12.29.14.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:25:48 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ipsec@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: dst: release the child of an xfrm queueing bundle
Date: Tue, 29 Dec 2026 22:25:45 +0000
Message-ID: <20261229222545.1239716-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

xfrm_create_dummy_bundle() holds the original route twice, as
xdst->route and as the bundle child. dst_destroy() only releases the
child when dst->xfrm is set, but a queueing bundle has no xfrm state
and is marked with DST_XFRM_QUEUE instead, so that reference is leaked
for every queueing bundle.

Use xfrm_dst_child(), which already handles both cases.

Reproduced in a VM with net.core.xfrm_larval_drop=0 and an output
policy without states, sending 20000 UDP datagrams to a multicast
address so that each lookup gets its own route. Objects left in the
rtable slab cache afterwards:

  before the patch: 20000, still there after the netns is gone
  after the patch:    101 (the packets held in the policy queue),
                        0 once the queue is purged

Fixes: b6ca8bd5a919 ("xfrm: Move child route linkage into xfrm_dst.")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
v2: resubmitted as is, at Jakub's request. No code or commit message change.
v1 thread: https://lore.kernel.org/netdev/willemb.26ccdb186d41b@google.com/

Found with an LLM-assisted code audit, then confirmed by reading the code
and reproducing it in a VM.

 net/core/dst.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f..6f0fd7f4ce2f 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
 
 static void dst_destroy(struct dst_entry *dst)
 {
-	struct dst_entry *child = NULL;
+	struct dst_entry *child = xfrm_dst_child(dst);
 
 	smp_rmb();
 
-#ifdef CONFIG_XFRM
-	if (dst->xfrm) {
-		struct xfrm_dst *xdst = (struct xfrm_dst *) dst;
-
-		child = xdst->child;
-	}
-#endif
 	if (dst->ops->destroy)
 		dst->ops->destroy(dst);
 	netdev_put(dst->dev, &dst->dev_tracker);
-- 
2.55.0

