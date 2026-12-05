Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443981;
	b=lF82zBoUTduCv1DBaCIdev9AWyck/JMgOo7AEhaQAfbtUu4srKNxh9s810c1o79cVdrl
	 N1bvg1eDa2DWCvUN/YFNOE0q5dBHsH0O0jrgMDFQ9kccjenWBldtNNmAHMwZ688MSHdbp
	 eGTPFAgmDyEw/ElpH87jeqwtO9w0wINR5OQD+n+E4Xvqme2nsu6OBrkjFmoO4ax3F7WU1
	 SlYEaAqXgqXv0BdBwbsVP4dM+TiXQy2Zoh8YArgIv0mnU/o45bJa9rG9IQG38NduHse0t
	 mqGzpQXilMCFB0l8pHsJrFOlP7IJvoUSt3tr5gbkqDwI22KTF27fxQaJ3y0eKR10svQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqlXH4cMtaRotmJiNsVpI/X3mDheN4XYHYV/u8mQ4qM=;
	b=WNhLRtZT6uKqLm8bsX+matlKwf9W7hXXKm9keYg7u8d8H0tSH59itJr8sj3T/buU4t+a
	 bINAhA1PJm6wN1WpiljVzvkQb39v/TbRLrAHV+q5PQAoQGLSDkaX1ou3RNmmv5Ho6eOid
	 KWDILOAZPyO09hMHMhqacaiMYw/t8ty0NRKCACGbxGw9JRLgzaE/IvH0OLvtMfpn730zB
	 yxGEuFwQvhpVvMH3fCAokeWSvcWqL0uVrVnqYtGwq4oO2CurzvgVcoxLiD52oFgoxsS4x
	 GqRIowj0NgTXKoQl0EcISzMh4FuEMWlflg1CPt8zSuZz88v8AtATFi2BbaE4v/H9hTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b="QEewcD/J";
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71447606A339
	for <ipsec@lists.linux.dev>; Sat,  5 Dec 2026 04:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71447606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=QEewcD/J
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38431138772so2317425eec.1
        for <ipsec@lists.linux.dev>; Fri, 04 Dec 2026 20:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796443980; x=1797048780; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqlXH4cMtaRotmJiNsVpI/X3mDheN4XYHYV/u8mQ4qM=;
        b=QEewcD/JdVehDVIWgQXiwX8XSFuGpxAkJ4zQ8bc8aX87EKDIHHTqHzzh8EHDij5SjO
         OmPiekZJsqFj1JLdlHciuzRNfqoETRvA2NdHkV9kw2dGc2AlzEQKKdKI02lTLIWYQjov
         aWZzTHYeukFFDUA2Y/FGacjNAUFkPYHUsA8cP15wEbxF+lvd+ZEpOb2A4E0sGTSF++zz
         4iDIOTE7yHlwv2Eo6YgzvnIkiJhFeYGdJa57pdyvZg65d2voun7Xoa1/dsMYGn9MzoLQ
         jExkrZLt1bwoRSuVlFQrEsCjTQwGvyTrcmuSleC4cAhd3LXnU348WnqP0FLncNjtsOgx
         MKVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796443980; x=1797048780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqlXH4cMtaRotmJiNsVpI/X3mDheN4XYHYV/u8mQ4qM=;
        b=2YIEmTCdKhwog5CleXO1F9VMGNtfmNo06HTzvhfRc+6jLUv7Y5lI7RJoSz3YOCKzvL
         vmb6kV02YBmk5VgfKXVJeA1JpoKcdceIan6VxplZ4lJ+a4O6KSMPXUfj+yLJkGOBLIVl
         zy+1BJ6SFtcXdJrZHA2bYgfEXtdUVgvyNIHw+h+yLaDYDjCZyDUaiNAPXsOLhur4+uO2
         fT+6gJ37EiYs+pEEWsbG7eMw3DIbbB0KcykaghCuwRrvLXcSXKaj1vo/n95qdGTJxLbr
         6j56VXk34YTvxIzdkywj9iAR0CAyeT2SjUBjffXJD8VdOPpMpQIHvxveCFWmwXw0U249
         tQLw==
X-Forwarded-Encrypted: i=1; AL+hErHoUiCqC2Fm/ZsSKXgcgS7wY7qiCgIwjsvZdMbdburVdvnnd7eV65A+LRso0riWBf2Xh4I+9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE5nhixcVO+Vcta0lObT5PDbAPNyokj3NKhEFG/3lDOdBFnxrqQ
	m/mKfLnhecFbJv2D67YfLwhNSY3InIWZ8CZuhY8A6ZB4MyJBo6sYmks0DenD6fWTZvoRYwHUor2
	XNYcdD3m/j977Gx0qYy7beQTP9WPA6N4i1jMrES4XRjDszE9wqGGd
X-Gm-Gg: AZFdTZdsBr3Jpr451oUew8uy0E2qMsmQOFfz4qlZ4CYDpl1fbqS/N5i/0lL50Cbwt1H
	SWDqrIgMEEq7lgGafaJ5aelTd8lsMcxHMC2pe7ipeLLXyQm0zUk/QQVCX5/bEgWcSvM1EnBWMkl
	4hSwc4rRc5Cj6Q59KpRUyGiZdzNrC0f3o6HFMxmf/Hae4Z6oP0vzRQf8T2bqy/YwY5aOuR5Vjc1
	dhOlR81Bc2Tul2dd9Fpb1FhGD8U8s+tCApKxv8Tg/JWHplOeaR37fqBgU6/Hp2m5df3A/IlP5SC
	LEV9aTNYH8R3wFseZnb09BnS5i1eac7wrASMBFPyw4iKcTVkNNq7xvAxnTJ+7nMbLZuBkeZxbdl
	nDCbQQ91qwFveHWnEiRIfuUZrtT8=
X-Received: by 2002:a05:7300:599f:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-387521552e5mr3735761eec.10.1796443980440;
        Fri, 04 Dec 2026 20:13:00 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521b3bd5sm625934eec.14.2026.12.04.20.12.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 20:13:00 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec v2] xfrm: iptfs: give a runt-started inner packet a MAC header
Date: Fri,  4 Dec 2026 20:12:59 -0800
Message-ID: <1c38647f-c20d-4046-9956-ee0a926c9778@mid.andrii.net>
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
Content-Transfer-Encoding: 7bit

When an inner packet's IP header is split across two outer packets (a
runt, which RFC 9347 allows), iptfs_reassem_cont() allocates the skb
for the rest but never sets its MAC header. Any packet socket on the
device then pushes back toward the unset header and panics:

  skbuff: skb_under_panic: text:ffffffff82071ea5 len:-65455 put:-65455
   skb_push+0x53/0x60
   tpacket_rcv+0x91f/0xee0
   netif_receive_skb_list_internal+0x49b/0x10e0

An unprivileged user can set the whole thing up (both tunnel ends and
the capture in its own namespaces). With GRO on the ingress device,
gro_list_prepare() reads past the head the same way, with no socket
at all. Rebuild the MAC header from the outer packet.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
v2: fold in the fixes from verification record
linux/patchwork-verify-2026-12/runtime-checks/pw-15031824/, so the patch
no longer depends on C1 (patchwork 15029420) landing first:
- if skb->mac_len exceeds the new skb's headroom, grow the head with
  pskb_expand_head() or abandon the reassembly (Issue 1: standalone heap
  OOB write for long MAC headers);
- write h_proto only when skb->mac_len >= ETH_HLEN (Issue 2: short MAC
  header corrupting inner IP bytes).
The v1 note below the fold that this copy relies on C1 is dropped, and
the AI-assistance note moved below the fold with it, out of the commit
message.

v1: https://lore.kernel.org/all/e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e@mid.andrii.net/

Found by an AI code review agent while testing an unlocked runt state.
Validated with a shell + Python (cryptography) + C netlink reproducer,
no kernel changes or fault injection; a sender without the SA's keys
cannot reach it (ESP drops forged runts). Tested: the reproducer
panics unmodified kernels, as root and as an unprivileged uid, and
passes with the fix, with well-formed frames; KASAN and lockdep
builds, panic_on_warn=1 on the fixed kernel. GRO evidence (no packet
socket needed), on f0e68014f4ac: IPv6 ESP-in-UDP with runts through
GRO + rx-gro-list at ingress triggers KASAN slab reports in
dev_gro_receive() (read of size 8); the same traffic with runts=0 is
clean, and the fixed stack forwards everything with no report. Also
reproduced with the sender on one host and a KASAN victim on another,
needing only CONFIG_XFRM_IPTFS (the xfrm_iptfs module, or built in);
present since v6.14. A reproducer is available to the maintainers on
request.

The patch was written with an AI coding assistant and reviewed by the
submitter.

 net/xfrm/xfrm_iptfs.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..2564e1c74c78 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -9,6 +9,7 @@
 
 #include <linux/kernel.h>
 #include <linux/icmpv6.h>
+#include <linux/if_ether.h>
 #include <linux/skbuff_ref.h>
 #include <net/gro.h>
 #include <net/icmp.h>
@@ -845,6 +846,31 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 		}
 		xtfs->ra_newskb = newskb;
 
+		/* Rebuild the mac header from the outer packet, as
+		 * __input_process_payload() does for the skbs it allocates;
+		 * packet taps push back to it on receive.
+		 */
+		if (skb_mac_header_was_set(skb)) {
+			/* C1 grows this headroom centrally; stay safe when
+			 * this fix lands first.
+			 */
+			if (skb->mac_len > skb_headroom(newskb) &&
+			    pskb_expand_head(newskb, skb->mac_len -
+					     skb_headroom(newskb), 0,
+					     GFP_ATOMIC | __GFP_NOWARN)) {
+				XFRM_INC_STATS(xs_net(xtfs->x),
+					       LINUX_MIB_XFRMINBUFFERERROR);
+				goto abandon;
+			}
+			skb_set_mac_header(newskb, -skb->mac_len);
+			memcpy(skb_mac_header(newskb), skb_mac_header(skb),
+			       skb->mac_len);
+			if (skb->mac_len >= ETH_HLEN)
+				eth_hdr(newskb)->h_proto =
+					(xtfs->ra_runt[0] >> 4) == 6 ?
+					htons(ETH_P_IPV6) : htons(ETH_P_IP);
+		}
+
 		/* Copy the runt data into the buffer, but leave data
 		 * pointers the same as normal non-runt case. The extra `rrem`
 		 * recopied bytes are basically cacheline free. Allows using

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
--
2.53.0
