Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927819;
	b=Jk7jO6oycTRZmel9lGykdKgMqueysFm1qbTwu1MQWxOodO2PtbLpTDutL6GtkEaqRtaH
	 doKl/REfC2auyyFNRhqH1oYq+KhUxA1yk2SRnHmi7OF4pa7QgkQvgaqPO5nTBa9dByL/q
	 QB7hoTzPE2sPysjn3NPWI0yAm8rafocdGf0dC2x4KLnhmvgsfDnTL5qqm8avDw0sxhnSW
	 SMFSFVjJ6TtPJCakqP3Bmp4TiREIhv9a+kkws4zs3NOuPXIucNl3UqnbnTPxHD7fd+tXS
	 y0snCGwUM30Tgyz8ZrorE99vq+gE00ZcPoXm7C+6xbZJYInn6Oy0+TGdvAWJqTk574w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
	b=1MTnTxicb8/BUBO9PddwgATevxHbR4+DFsL4rvDwLvkpq3jAFddpljCbT4jIu1Zy5Kmi
	 DPOhVgjnaZDPko+H9qrZOdYnP88XhjNaTyvX9aiCKmRJWoiB9XqDTeNXaR5HZJaD94BbS
	 PLaKyTgVmIm5XVbu2bmFmBv+jLlDfKdungEmMa4whkI5OdipMNQjccreUQksUmSjxHs47
	 Pu7OUDIxU4ZhqQrB1nbO+FnxzppF+fCjCmagC6jF5wdRZ8aHas17HEerBmhuE6A8/7YpC
	 OBNQBREaOkmhMDz/9i1ih28Ljw6i9mqVeFezU99/luT9fS9ohlpTbefpwM7QSLeNMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=R5Hv38wo;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E87F606A690
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 04:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E87F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=R5Hv38wo
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38190551625so17766111eec.1
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 20:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927818; x=1796532618; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
        b=R5Hv38woB5kWk4fQSIcLVl2ziCryHy/Fd8yvpXWsz/xacf9kXG4fYOtVsoYre375V2
         uGANaSXsEKU5lCd0DKcZIyzJycdBP0ppztvSbnQu8SsleTSOebfn8gSNGVC1f17gHsvW
         oySUUDEslHyRFv5l7k+RNadF9LFU0G6ypNxCezJjbuZG0S3IaxZmZe+gZk4810tCeVnB
         XcewHpADKuiJm5Kx3cyGiN6ubET9y+FzUsGFZx09phl3D++WTJfYFf3ZzwIY3pP5BYE1
         /AyssWFRcDp3crLqB7nAWwhHJsgQeX1jo/janWwX3KCwXgnGkk2SFCBcEiUwTWE2k0fh
         YMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927818; x=1796532618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
        b=mYkoDjgzlwXGdBG/5qvjfaII4528+o3E8o33TEfkI44uuWsKWJHHmKXdal1zF0wzO7
         NV650erV56g2+LP+puI4qfx1L/1BFshosSuoJftKIlUqnpM4g0XoIfdHAf+bEGfQKnUc
         eojpEeqyPEvucKG+liYs8gECc58gzEzFN8fv3G1O8goGpgfsmErXoD6CUpEbz5KbPpsO
         TRJjgkWNPX9FGUN3+4IYPQdC4/nit6nspEOgKN6h2ba0XF5d1ZVOYFbysCcwpDTjC2aV
         jv1mwD51YXg6xbgPPYNtIfldbpfMlJ365nR7h2jXMZMTAxClPEq+fj9/xexlVp3Jgjkl
         hSZA==
X-Forwarded-Encrypted: i=1; AL+hErH35Q2Z8uiWMGEj2VKdYbV5AKZh3c+rNnpqPa/VZQOHWfXOVWrFwtytyqioSB+exjzwEkh+9Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+iv1sGG2ESUgkZqedevNCxS827uVwhWxFePXwFsspKJtADz1nA
	CLGy34bHOqwq4D6cb9NBsAnO3jL10/vEm/GBFUdcryR76VVYhVNJ58uCCARVjkVbyEFmZdvV55Y
	AZdQvvrgVRPbfryKZFsQoL9djKihV7Gj3rdEAszeYmqaeDBvLbzVT
X-Gm-Gg: AZFdTZepSeso9oXXuq09eCNfo+y2tAlFJ4MwnmZtjjsC8J1r4q0BTePPKXMhIrbXN5k
	6eHNhb2IwOGoKFOoXlsAgX8eF1PgXE9uUxJ7OQ/JOfgXn1Ep4BWl4wdhKv4gpbMQgp8U+AjGkLf
	oG8yVNProoz3z+pbGGQIHGH2hUEwERRJsvPwKmwbvbfvV7BDzuDazh6AxfmUzQ6TTcONLUuSEFb
	05GkQ5NE+QhlstCkX9VCdHrcRi4bxiZjZsE+dS1v3qTbbf8cCHB35VmhdCsmRfuguBtodcurkDk
	qzATEGRM40mV7BgfiMxzRjndT7ru4hixxFcc93ZR/8goE+Bj9uD8VsW88wOzFr1OY2UwjAANrxP
	6xyJZpOm8ScuVfpyNoSKxNsOr6Os=
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr27544088eec.10.1795927818168;
        Sat, 28 Nov 2026 20:50:18 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:18 -0800 (PST)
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
Subject: [PATCH ipsec 2/3] xfrm: iptfs: count the IP-TFS header in the ESP padding
Date: Sat, 28 Nov 2026 21:50:10 -0700
Message-ID: <b29b7bec-1cad-412d-a8ae-403ee82259f9@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
References: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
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

__iptfs_get_inner_mtu() aligns the room left for data to the cipher
block size without the 4-byte IP-TFS header, which header_len counts but
which ESP pads together with the data. With AES-CBC suites, ESP then
pads full outer packets past the MTU by up to 12 bytes: 1512 bytes on a
1500-byte IPv4 path with HMAC-SHA1-96. Their outer header has DF set,
so they are dropped, and forwarded traffic that fills outer packets is
lost; a TCP connection through such an SA moves no data. AEADs such as
AES-GCM are not affected.

Count the IP-TFS header (x->props.enc_hdr_len) in the aligned region,
as ESP does.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4b3faf610cc6 ("xfrm: iptfs: add new iptfs xfrm mode impl")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent.
Validated in KVM guests on unmodified ipsec master, without kernel
changes: of 200 datagrams of 1500 bytes that a gateway forwarded into
an AES-CBC, HMAC-SHA1-96 SA over 1500-byte links, none arrived.
Tested: with this patch all 200 arrive, and the largest outer packet
is 1496 bytes.
Not tested: hardware ESP offload, the existing net selftests.

 net/xfrm/xfrm_iptfs.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index c204f41a57f59..bd4d445428d6c 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2501,15 +2501,20 @@ static u32 __iptfs_get_inner_mtu(struct xfrm_state *x, int outer_mtu)
 
 	aead = x->data;
 	blksize = ALIGN(crypto_aead_blocksize(aead), 4);
-	overhead = x->props.header_len + crypto_aead_authsize(aead);
+	/* ESP pads the IP-TFS header (enc_hdr_len), the data and its own
+	 * 2-byte trailer together to blksize, so the IP-TFS header belongs
+	 * to the aligned payload, not to the overhead.
+	 */
+	overhead = x->props.header_len - x->props.enc_hdr_len +
+		   crypto_aead_authsize(aead);
 	if (outer_mtu <= overhead)
 		return 0;
 
 	payload = (outer_mtu - overhead) & ~(blksize - 1);
-	if (payload <= 2)
+	if (payload <= x->props.enc_hdr_len + 2)
 		return 0;
 
-	return payload - 2;
+	return payload - x->props.enc_hdr_len - 2;
 }
 
 /**
-- 
2.53.0

