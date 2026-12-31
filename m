Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703260;
	b=FSoBth8bxvyIvjh5VEUPXmeBU7oAyU2TVJ/zNcbzO3oTvofr1eFkRMMjqwQe2EmtA36i
	 UQWLUyJgvaF4e5twpLwIYg8pJGNJJojRmv81ROrH5wWsn5Bb5EDycghb542Jk7onZudKi
	 FAM2mTg0ymwEhuzWVlRkJLSFeAF8nBdGGHSR49rOn96EDjbrhM9sOZ7kJZ10cBTYtWqhR
	 o2wPfqcvcorKd4W5VMzzeAf0l5OIUSOa0aP5kFmJodOtTGl0pUGdMh7WCNtJ14Pt50I/V
	 8wBZslQeLDIvqph49gWfMCJoWxf3Cw0j24a1PHzPMCMQCoiDHFDJLMEYyIWwjzWG6lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RBsGQxX+7dqZqZlasYsXeBHRODX41y4zOq8Z4HZv5SU=;
	b=Nu4ku1oUGrmSDyE+LofcHmd6a3M4Mf4uRV/EBf+6/BV4d2p3K6pVdRZLLYuR5KyI9mmY
	 sf85wvqKYNf2pbSBIC55tiHzk+AguRD/rjlkmsydH3as5dhpQlPT9xmsGK88RokfWpI+6
	 NOkDHhJEEQZVWb9QO0poYQLB80DbbwkyUBBdX2cpZNFv7izI9TEDrI09LWo3pms/J0gfI
	 uM4H8ULI8oRJklQ1Y+M4WwEka5EVNyszOe7ABd52fdMVrVvHQrPT4jqbhhss0DZKUzFsW
	 Ivihg9byrkHfH5JSBYVFGCXKW5cHYbdH5LnhWBow27qsbqbpQcMZV08tl1qDZAoWigw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZjZ4NvV;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65AB606A683
	for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 07:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65AB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZjZ4NvV
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f72cbf9d45so53209845ad.0
        for <ipsec@lists.linux.dev>; Wed, 30 Dec 2026 23:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703259; x=1799308059; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBsGQxX+7dqZqZlasYsXeBHRODX41y4zOq8Z4HZv5SU=;
        b=YZjZ4NvV89aPCfkdRS4DJHEHI2MxEeZTrO0cEZVORD1UPPYSV6jhI8uR+KyUfBB1RQ
         OBzL4EsU7aYhuVC3LTDMt7WqRWcDAlWl5o4YJZhGloNeNa6dGtKbx5Eu5O1lxZA7YW/J
         QKLKkj6iAJJS93+v5d9J1mLkQeGkjdXz08+I79evdyrezFAydS1sORrZxGYSJQGXsk71
         vcRuDFp91i9k7S0FFT8WZpdWnWMzjsNCbEFW/3fb1wdbVjSuPJfK4DjUnHw61tTOt0zv
         rneaYtOoBR7omzjZPiD8YhdneNSMlLxPgXCWXvGqrFOIOlNmkyEHKmzzWals93F0ayPm
         vp4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703259; x=1799308059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBsGQxX+7dqZqZlasYsXeBHRODX41y4zOq8Z4HZv5SU=;
        b=jU13kdCRq7QxElaeZtB5FsxkK1hIcpTzTpqIYCPFfoKyn5tLi1Ytthfk2z+MJsBhDn
         SNacLgwFwOno3lFtRRYGEVmCiG70MVO/vzLyL2hgDA90mlPW/aZnJdR2O95WosxO38qj
         EEr5U1KPjT4EoFPV037KS7TSNMGf+jkCQ9kcptOgNID9JFavLWbj0TL0E/soj1BF6YAu
         jy+K57bLGdPf1V+ido7ii4ebAZ9PIVXNP0dhLtmErChZF/3bihXRsMtlkMkucOyxe2NX
         83+ikGru3L+WhD94y1juBfZNWTbjNa0sPCLb1G2CoC0hC5NKPHdRVERIXa6X/X3qf5bp
         9LUQ==
X-Forwarded-Encrypted: i=1; AL+hErHfcnr7/RkGbnDUYmbHUY9o0oln9v8WI595NYog0faqZ0qc2UR0rnuEodv2+PnSYbFiMx3Qsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeXDkQrgflGS2SKt2ssMiqLkMm1bmc5HkbE8HPotcLWqHecIp/
	3NFGWa3dV7gY+x9ZbLmHXsg5B2zNEwnA6+RsPsixECWUx8Jw8U+xUAo=
X-Gm-Gg: AZFdTZdFqJsOs0sAtZlSvPdWzcz7geZbk/v5FDrZP6VqiwTT3ZU/f4G3UmYcAynlKju
	bX+PjgAe533sJ9lJUi3zb1gyy8FTHoZcqHjBGM6EPN2iP74AGj+jHMEgOaj3JT+qI9v2lXp9l9X
	zuJ4RxNLsmCc7PX6A0WMxrdnUnEksecWDPT1e7K332Md5dzgg9nf5+Zqvd4JCuq4XHI0sdlqlg/
	4KUKTLLcTbL66A+8TnWcWU1ah/PQkkoedQC0D72oxq4ID30cVvMYp+FvHcjFeglW7OC/mA1In6J
	Am7P2jHXDbBxbuKRiApj6xE0Bb9xIhi/E3EUxtdiCFT/MGqnarEBv8c0yxIsJGO7cDQLFzoG20B
	+4U7TuU8vJmRaN92R+Ssn6owoqQvsMdbBvvHzdv74Z9fmgXTCrUE+cDOuy7OF3dHSFwH30RG7qi
	ucRXR3naIjyBVl+j0TwncpdTOIQs0aa7d8pxBa7VzfEyHMAfAmSj8BcKEZRDqjrdHsveFwkLRNZ
	P9IsKtC0ZXANs0b2Fc3nd2B7/Oq5sfm5XxTgfYbNuPOtrzlsCUFcncvtsfqMBElErrdX0GkocUe
	kfLpKg3HANVqm4moQD2gwtn0Vt4hPMrD/UKFqUdJAI/58iqceMA39kMGU2eH1WrTSatD5ClQ3EX
	jY8Z/M/d4E1C0
X-Received: by 2002:a17:90b:4407:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3bbbb8df95fmr19642814a91.51.1798703259035;
        Wed, 30 Dec 2026 23:47:39 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm21253389a91.2.2026.12.30.23.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:38 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec v2 2/2] xfrm: check the length before the pull in BEET mode GSO
Date: Thu, 31 Dec 2026 16:47:26 +0900
Message-ID: <20261231074726.2740709-2-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231074726.2740709-1-malhyuk97@gmail.com>
References: <20261231074726.2740709-1-malhyuk97@gmail.com>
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

For a selector with IPv6 addresses the BEET mode GSO handlers find the
transport header with ipv6_skip_exthdr(). It adds the length field of the
last extension header without comparing the result to the packet, and
returns -1 on errors. The handlers pass the offset to __skb_pull(), so a
destination options header with a large length field crashes the kernel:

  kernel BUG at include/linux/skbuff.h:2849!
  RIP: 0010:esp4_gso_segment+0x79c/0x7c0
  Kernel panic - not syncing: Fatal exception in interrupt

No nested ESP header is needed. An unprivileged user can trigger it from a
new user and network namespace, in the same way as in the previous patch.

Use pskb_may_pull() and reject a negative offset.

Pointed out by the Sashiko review of v1. I reproduced it on the IPv4 side.

Fixes: 6f297068a069 ("esp4: support ipv6 nexthdrs process for beet gso segment")
Fixes: 25a44ae93d1a ("esp6: support ipv6 nexthdrs process for beet gso segment")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2: new patch

--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -155,6 +155,7 @@ static struct sk_buff *xfrm4_beet_gso_se
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
 	const struct net_offload *ops;
 	u8 proto = xo->proto;
+	int off;
 
 	skb->transport_header += x->props.header_len;
 
@@ -180,7 +181,12 @@ static struct sk_buff *xfrm4_beet_gso_se
 	if (proto == IPPROTO_IPV6)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_IPXIP4;
 
-	__skb_pull(skb, skb_transport_offset(skb));
+	/* ipv6_skip_exthdr() does not check the length of the last header */
+	off = skb_transport_offset(skb);
+	if (off < 0 || !pskb_may_pull(skb, off))
+		return ERR_PTR(-EINVAL);
+
+	__skb_pull(skb, off);
 	ops = rcu_dereference(inet_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment))
 		segs = ops->callbacks.gso_segment(skb, features);
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -191,6 +191,7 @@ static struct sk_buff *xfrm6_beet_gso_se
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
 	const struct net_offload *ops;
 	u8 proto = xo->proto;
+	int off;
 
 	skb->transport_header += x->props.header_len;
 
@@ -220,7 +221,12 @@ static struct sk_buff *xfrm6_beet_gso_se
 	if (proto == IPPROTO_IPIP)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_IPXIP6;
 
-	__skb_pull(skb, skb_transport_offset(skb));
+	/* ipv6_skip_exthdr() does not check the length of the last header */
+	off = skb_transport_offset(skb);
+	if (off < 0 || !pskb_may_pull(skb, off))
+		return ERR_PTR(-EINVAL);
+
+	__skb_pull(skb, off);
 	ops = rcu_dereference(inet6_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment))
 		segs = ops->callbacks.gso_segment(skb, features);
