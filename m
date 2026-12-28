Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469869;
	b=2PGP5787cb/y8In+UsgShRic4bqSkburOK+LxRNFTJo5tJtClNvkYDyQntD1FmjoZR7D
	 6kohCrYoLp+m/P9ySMCu5t5yh7y5DjnUVZvnM5PrItanWct9/NDX1QjJnTMIjUXDoZ3MZ
	 bqWOdoqaWWBTqkgvWXZt3C17fNRyaOzmEntVnvh4CY8MkaBUXG2fR8VQno4vNCMPfuPTw
	 YcQ0GXmaaE0HwPwzgqRGuSg+q7ou7m8gPz5osc4HCGIxWuHJzlgcVGJZ0VxqYQdBXSV7K
	 GBC+v7/q8ui4gX+SEJFT+5xR2yTO0ArDXliy0OddLkK39b70f65pRcAtpfiIFBD2/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
	b=2sfDiO2LsU4OYZMRr7nQnuDgQormnVpV8w0xFqg2WKhcE2Ao8u1g1ASqCq6Wypxmy1qO
	 JaCx52CVOOdP4qvaEPAlW1tkpeoPJ0WqoRNM5J/9AHAZYubIPQTf6N3sDRysMuhqQYTel
	 GcWcBhBc94Kxb5vhDpPNphxLn8JQBcFOjY4HDhqlpXuLMTsbIWFTwRZzcOxZoQle9T9QA
	 /m3/+hAjkEZq2cgLaL/mw05I71oYod6hD6VDmuhXNHekdGCddq7xQlFCfbp3ArOvzZrbz
	 Xy0xip516N8iIQUpZYuzZnNM1/Qe4W0CJFvB5XtlwCreRlvymwCccBBuuq77Z9Sw7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiJ98Oqa;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C50606A69E
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 14:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C50606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiJ98Oqa
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f71bcc2762so29034735ad.3
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 06:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469867; x=1799074667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=YiJ98OqamNiT4Mk31eOznaAugIUJtCunawZchgt8IrgHVEGW1guVdeHlFQZSaLIIfL
         082kFK5iuTwqXeK3Rj1YkfsIG770tsA6BGF6H0J2VykylooTEuV/X9GK1i9amouAoLzX
         2TXkzfZTa0Xk7oSaFjAzN02sThbyy/yz0ZaRqBzdC5lXa3jr/yqkf6mpFTeEzu11InTI
         rdSTQz7D7Eqwl5Bu06yZLhrlcH3RwcHnLe+edreuT0kUvBQEntFHJMzP9UR3Oy82uo72
         y9CX6HhwC4N3PoixmAc6WwkuNKEaBgMP5sY/3U2qXzAT/EVA1nppxCyPfMrGIeZV5jYE
         zLWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469867; x=1799074667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=hYTLVny/KqUxx5zVGHozO//+Ed32TrjBN+bfmLd8kGnNp3DMp63lmR5lQGts88xvq1
         v0EjJoABQ0H5RZ1aksEZmg7GUI3Zf/pMozdow2kN7/Lo8F5KvhXQNrvFghHhRuI9Ubpr
         RqiUM0edcraozJ8pwUYGGCPoRfHZfQn1ezWPSKjv7XnpvF1UX2t62LLmSMEdxM27Ps8I
         uYxvzBRdf0Or7M/b7sS3nyqJ6X1cbPcsRxsTSuA6eaB+cHiETf4KNG6mShz0GjSug+Wa
         K5fUtUYkQoXQVqfmpm8dgsajgjiT0/GF4XL/FGCo0xIY5Pot+svwfjD4azTtIliM4nWm
         9rNw==
X-Forwarded-Encrypted: i=1; AL+hErELtMm3fO2sFr/7n2xmZeXXUxHjeJM13ZTIlnH/q/c0oYbNK8aoyMOKKA24Xtrg0W00tUklzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEzxjx93FC5FLBjlnxrNydYlAGTFneQPoHcnuzv10heQD11Maab
	J3ozLAyrJp77ZrxypMMm+NaWvls113KQv5dPMkYXQ3qNL8d6e/S+cPcy
X-Gm-Gg: AZFdTZfcQmi8p9RIBXEm6qLzz+nN4gOWA0GQtSNVXMfrZyxzbIOtzGx2xI2QbiU2Joe
	o+NIqPKpMFozGLwyGvOXhQLbNpV74NjovrphWmUYQ9dhAyGgjfZSmKA06c34QglIHmeeJU7vEUs
	n3yIiQwfUMYWUeqXlFXbjKT5tVujzED7ea+AvP0tTkR5n52a7kQ4Y0C3AhqoWgEHv7ysVAW6vdT
	TCDs0ziAkY6VDbTbvmHlLFYUYAoE5gTEvNR8Hql/NUd5ovKjb77zOpHgag5pZsryWmVs8zKMLVR
	g/nQAbme0uiecpyJj6Ai3vdNm/DqU2bs7R2KhMTL6Sxj61xnoT3GB/BdfZb98B+GCI4lvq5E7r4
	/BZZwEzBcWCPtOr32wmCBBfX13o3u9cbqqzWdMfiBkWSMr31h3Pg974i2i+x0uzZZuW8tfeEbAS
	UdqrNiLsk3EIa3WiMsJwYrI/JksPkP7lKkM/lpFeJQXhN1twH6sQvJA4j00DR9s7m7RHLQafVpY
	qXjNsbDaGcMO3W8VTEqQIeIVN6mQaIdg/prI0oVSgcVOr5384lQF/XwGq3oPrAWfgRmaDdkXwUu
	gkxQRIfxH3AR9LATYqMU1QZofMuafnJksZcF9X7G707R3Mue1hO+c9jSSyHon6uMRX9IPaCkANo
	bKtYLBSbuLFEK8QBngW0arQcmRNV2WxQOOpx2UcWVevgwimvAgqIbEmPOq1q3IpIPMFXbhS57BF
	W86T/CLmfSo4lSz1IrwwUDHXD8QPqCflFRC1/zOyUd0Os5gHM3nZCja6VcGwFOYMn9S7NktOh9L
	eRQcuokQygBFLBzN8ZKUCmjvR9lqN2FY+C8IW/lfx2hV6UJUrhGMOTl0GMu6twgpPCnUh26itUj
	MsTzoClJSHEvAaqL4qEYUrWL0A==
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr188862955ad.7.1798469867511;
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 2/2] net: migrate xfrm_backlog when a CPU goes offline
Date: Mon, 28 Dec 2026 09:57:37 -0500
Message-ID: <20261228145737.204161-3-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
References: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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

xfrm_dev_resume() parks skbs on the per-CPU softnet_data.xfrm_backlog
when the TX queue is busy, and xfrm_dev_backlog() retries them from
the NET_TX softirq of that CPU.

dev_cpu_dead() migrates the completion queue, the output queue, the
NAPI poll list and the input queues of the dead CPU, but not
xfrm_backlog.  Skbs left there are never retried and never freed.
Now that each of them also holds a reference on its net_device, they
would additionally block unregistration of that device in
netdev_wait_allrefs_any().

Splice the dead CPU's xfrm_backlog onto the current CPU's list.
dev_cpu_dead() already raises NET_TX_SOFTIRQ, which runs
xfrm_dev_backlog().

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
Changes in v2:
- New patch.

 net/core/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index d11296224dce..fd4910ed6b54 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -13195,6 +13195,14 @@ static int dev_cpu_dead(unsigned int oldcpu)
 		oldsd->output_queue = NULL;
 		oldsd->output_queue_tailp = &oldsd->output_queue;
 	}
+#ifdef CONFIG_XFRM_OFFLOAD
+	/* Append xfrm backlog from offline CPU, xfrm_dev_backlog() will
+	 * retry these from the NET_TX softirq raised below.
+	 */
+	spin_lock(&sd->xfrm_backlog.lock);
+	skb_queue_splice_tail_init(&oldsd->xfrm_backlog, &sd->xfrm_backlog);
+	spin_unlock(&sd->xfrm_backlog.lock);
+#endif
 	/* Append NAPI poll list from offline CPU, with one exception :
 	 * process_backlog() must be called by cpu owning percpu backlog.
 	 * We properly handle process_queue & input_pkt_queue later.
-- 
2.56.1

