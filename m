Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861827;
	b=ENE60a9+g/TKzhCnEdqUxw7fttIdHdde8Ctm7d5mIDIJ+DVEiCUGFfe2MjXv0uAkXKmE
	 lVqYVmYfLUjUb9XcbQ2kw76Qlgf55W1WPITPLv2ajOQZD7B1wrJidZ3VvuJfu1AwlHTyv
	 gX7TFRF6pJ0K0IxALGpcGyqlblRt1CKloBIiA0nsIfcGYGWuyra9kcyO8/lPVPCpFK+2V
	 Or43NWAG/kjWNFkGZPaSkgVybdOf/pcJxpS70NqSOAqyPwXPVN/R4btfzKhG41k9oQUwY
	 oIU/YTkv5lVIAhhTJD1vjZL3mrROHVkQ1kDndw7lVH0vnGuETKEaFuz1zrLnro5Qq1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7z7VCmMA2ApEJTamQ+lmyjiiuGY6UHce/VD3+JNOL9o=;
	b=Iqkc2JH9Y9ZicHQAHvQ6leGFBkYVWL60oUV66tC7rmSaoDOCgbalORspz0KLwHQqYWa5
	 f3J6vE3OLWFC65Lg4N+nQhetENMQLccXBvxdC1XiVzPpADZwOtSqFRtASgtDBJdgfVPyr
	 rBsYFGasZQ2Ta4rw0ObcUqUjiPmTs9Sgs6qdYcdCx/QeTWXY+It1PVdhxBTojpFXciqiT
	 siyR+JnKX1uSG0g0ODae2v0DBD3rDv63QuifsgP54kNc55L4DF1wkrYFWAmWAKXBt+8/S
	 UrvR6DVOoawLwquEJqPjy5MZn1VYNp5SY5cHpzzGEuKtGH9rLuHUkDro+nPL/WW5miA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ7SQBbo;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4284C606A697
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 00:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4284C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ7SQBbo
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso339381b3a.3
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 16:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861827; x=1797466627; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7z7VCmMA2ApEJTamQ+lmyjiiuGY6UHce/VD3+JNOL9o=;
        b=KJ7SQBboc+mXT/k/N6CxLv1+a2s+ItHQmmsn2FcnuNOkMq3XBevSRzeSvtNMf9b3Xq
         u1NeBtVx2+djgPW3tkWautPAq5zCjde1cVmyoVmdo3T83DmucRwod+z2RbRT7LSoZ+Cb
         Fvf+RZsD7uFrvzOMwWBU/lwU0iFgHLgAbGFjQLo5TpDO9rw/mSgkdikubtJuBp1qvO99
         2sSv+sUSUAIuLVvx1L7ak98VPz9+aFGjqzf7WN0KCsnn5MkNWJ/jTgGzEW9yaPlyfk61
         w60G1un1aF/uN5Ca1nqnf0lyLGEEGSNLjIo9UtdoKtzFKwPEnI1Knu8gDYIXvYqSJbyd
         z/eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861827; x=1797466627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7z7VCmMA2ApEJTamQ+lmyjiiuGY6UHce/VD3+JNOL9o=;
        b=ulTZGbXjrD3F8XF19lkqAlYnWAx/z1f5/WB22auiwTAMivhXaFq0t9oUrBkgU7NgNU
         j1H0bVNjqx5Zu/gGY4JyyDRJxDhE3I3UHR8Oousw/0J5BXGvKx5fI7go61eZrbh0SMby
         H71ld2mmZ4xpcptiUtOKWtpMOBpHC1w5V7TZDgHB1wFIfpah4fIZ0VqpOh8u2xrdoVpB
         jUgGQnj9rWAImraHO06RB7xlltmoaMBeZ1BRLyGq4js6/MwpeMZn45h8FU1Epkkm6irv
         KVb/XOOffmt6f2sMZpIOYJbFUEkWomsUGdcSk+MvEi3hbdw25eMYxzVolzIFvYqD1SE9
         J6lg==
X-Forwarded-Encrypted: i=1; AL+hErEicYekLBArVmaDNBz0K5ho/aY/ySs4ygd7sJtM8/T+y49VZjluXTE7Z5wtMNLm4XDs/xRdUw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnFlegfptsjud/zdLiFo2WSD6DYaDp7tuBvXW6qENFJt1AeUU5
	ZP2/MPLRVFQDzes5AJqrqpEcVqI7j+1dvNHEhA46IeCtEPV/nb9c/3oJ
X-Gm-Gg: AZFdTZfk1FScCcwnExCW6zghhs6ezRwKiprQe0bSaNecGBooBenV2OgucWqbe/066MI
	Ipttycf9PvaHhEsjpi6iOxE+WcDD/I1J7wHEIgyovaA7ohPl5AvTlatx2+JSKIHeb0OqKpgdExj
	I3AKM+B202Syc4FU2YWI8ZbAgXDoD5WF7y8RClIN0YdUSFxKwiNWL5rEOa4bX2d9S9oVzT9vUki
	zsNtcYh8XKSANIVpUp38pGqhV60Sjk3BKTlLTZ+HlN+2qx/GGPkkQZsVEnS4EREWqY3gonSh4n3
	DVPwZXPB8KnXVPcHj3dUQa9aPB5Awn33lepjKvndM1i2R4gGOodjDyAzgLrB2Y43Pyug32ueO52
	S2Yemq462qOkifdPtqF62UUjFARZYFLLI25sHg2eO6KXy0FEcRX2tMsKOjatZn/MskmvmbJVctB
	ER7suS4sDaJxEqX/X0Q6vfDKnx7/pFxf5ZOV8oriC0gbCoFfggN0DmEmsG96rNnwDY/pFRfN7AQ
	8afr7JpK6ZuLCkb2Zsi8S00LUbQYmu0vGLsWRLhL41HIKGMu4rZ6CKxWwulpbyjlMc7bIpdPxTf
	0BDriyIGRFJkq0Y17IXn7Z7HsOxLC7UzburOaMH4x/uK8HdA0EhmVBfUucCNmxLC85FK3qGOvh2
	tR+gaY/TcTlDEmYCEkADsM0d5WusSpve0SkM=
X-Received: by 2002:a17:90b:3e48:b0:3b4:393:453c with SMTP id 98e67ed59e1d1-3b881422c94mr5124016a91.6.1796861826638;
        Wed, 09 Dec 2026 16:17:06 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm1244284a91.4.2026.12.09.16.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:06 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: [PATCH ipsec 1/2] xfrm: ah: reserve room for the BEET mode headers
Date: Thu, 10 Dec 2026 09:16:47 +0900
Message-ID: <20261210001648.1707-2-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210001648.1707-1-z2ad0nam@gmail.com>
References: <20261210001648.1707-1-z2ad0nam@gmail.com>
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

xfrm4_beet_encap_add() and xfrm6_beet_encap_add() put the outer IP
header at skb->data - x->props.header_len and, when the selector
family is not AF_INET6, move it IPV4_BEET_PHMAXLEN bytes forward. That
is only correct if header_len contains room for the BEET pseudo header
and, for an IPv4 packet carried in IPv6, for the difference between
the two IP header sizes. esp_init_state() and esp6_init_state() add
that room. ah_init_state() and ah6_init_state() accept BEET mode but
do not.

With an AH state in BEET mode the outer header and the AH header are
therefore placed 8 bytes (IPv4 outer header) or 28 bytes (IPv6 outer
header, IPv4 inner packet) too far forward, on top of the start of the
payload, which the AH header and its ICV then overwrite. When the
payload is shorter than that, ah_output() and ah6_output() write past
skb->tail, and into the skb_shared_info that follows the data area
when the skb has little tailroom.

Reserve the same room that ESP reserves. This also makes AH in BEET
mode with an IPv4 selector carry traffic, which it does not do today
because the receiver finds the AH header shifted into the payload.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude). I triggered it on
unmodified x86_64 kernels in QEMU with a reproducer that I can share
privately. With this patch the reproducer no longer writes past
skb->tail, and pings over AH BEET states with IPv4 and IPv6 outer
headers now get through. I did not run the kernel selftests.

Fixes: ac758e3c55c5 ("[XFRM]: beet: fix worst case header_len calculation")
Fixes: abf5cdb89d09 ("ipsec: Interfamily IPSec BEET, ipv4-inner ipv6-outer")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/ipv4/ah4.c | 3 +++
 net/ipv6/ah6.c | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/net/ipv4/ah4.c b/net/ipv4/ah4.c
index 320941697..cc696fd36 100644
--- a/net/ipv4/ah4.c
+++ b/net/ipv4/ah4.c
@@ -537,6 +537,9 @@ static int ah_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 						  ahp->icv_trunc_len);
 	switch (x->props.mode) {
 	case XFRM_MODE_BEET:
+		if (x->sel.family != AF_INET6)
+			x->props.header_len += IPV4_BEET_PHMAXLEN;
+		break;
 	case XFRM_MODE_TRANSPORT:
 		break;
 	case XFRM_MODE_TUNNEL:
diff --git a/net/ipv6/ah6.c b/net/ipv6/ah6.c
index ec9aba2bc..264a4e945 100644
--- a/net/ipv6/ah6.c
+++ b/net/ipv6/ah6.c
@@ -747,6 +747,10 @@ static int ah6_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 					  ahp->icv_trunc_len);
 	switch (x->props.mode) {
 	case XFRM_MODE_BEET:
+		if (x->sel.family != AF_INET6)
+			x->props.header_len += IPV4_BEET_PHMAXLEN +
+					       (sizeof(struct ipv6hdr) - sizeof(struct iphdr));
+		break;
 	case XFRM_MODE_TRANSPORT:
 		break;
 	case XFRM_MODE_TUNNEL:
