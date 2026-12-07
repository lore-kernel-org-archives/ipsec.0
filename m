Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617976;
	b=gED5MI6Duk8j0RrzdVn3s8iAvLBn+Ygu68Tae/wL89ZalWMmKVlC43bn7+lhmt9BF70s
	 iQvscWFWWElnd5vweoYyo1IUJPbMUWQaCq/Qd9E4qnqbUs58hZy4hD4dQ0VJguI6xMvkA
	 AcWbHbxMwiKn2bN78GVIv5CNzTHsZ8w7p4nTxcGdGDAqT0qCOmWExiv2ERDXzljaaT9ew
	 tH9EzrbJUTESMzmPOO8NTGXoY7NgH14VF91wrLzkY2J/bMZ+3gEWnNBiaVk72czoapsUK
	 ZTDHY/BkOxjDM1xjNDY8EnXLyBtzTZutt6txQjvQLBjldVTGsi3Cjod/OK1ntFkMHBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
	b=vgljDrkPbLGC619fvHSrnWF2+zJNpuZOZmCBpEerBft1cXgDNDw6k0y+xLkvhF2Wk8+g
	 Zqk2jpQkHZy7EC/c8tAOGdoW+9tdqxqp2cUA7QhhcgL9KjXbAJ5M/IuD7LpJg2kg5TsUe
	 1UjxRXYijesIzE9+pWC3YeZ8gdkcjNaG0JRi/Txww/cr+dBstlWIRCfk6oEKEYruU36O/
	 r+Md+/8DVyydmD/hc/OuMJYI2GoSU0O8ES0WWEr8JAECHRnn7+K4/deI6m2UDpTVDOf+v
	 EgyGh/Q7sKl2B+ZRUCGNnRspv/tG4LBplEb1/VgT7r+tu1fc6eisnpYmnnwqD61lH5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=QxMx7YSK;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32AB606A31D
	for <ipsec@lists.linux.dev>; Mon,  7 Dec 2026 04:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=QxMx7YSK
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1274695a91.0
        for <ipsec@lists.linux.dev>; Sun, 06 Dec 2026 20:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796617975; x=1797222775; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=QxMx7YSK8GkichRXcUgx8lJ0i1jBYG/HIl61APHHV2uSD6UaV9TEQ/0G/lP53cjlRp
         63qSiyLN46D5NZtAJ+B6jeMxydSiniJlHOAD6LYn9l/TH1AQ2lSDelwTZgbKWveF4o3G
         W0/KIm+Bilen+u6dGOV1cCHq6qixf6Kn4IBEWxPXkk3pwv5zybHSJJ4QQQ5eeoHae81x
         8pRrUQSO29yeDCMISPYOdMkLk8si3LgE5hNZiFLSrU/m9vgh8h1jGmr7801hM8sGPmmK
         2lDUtQdlNIXVUvxGUQvNO5F4bQn43/s3o+STHp4w0XHqcCSM6/3lL/V4B1FAeLiiKmCM
         4BKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617975; x=1797222775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=WWjaiF1i+cfNkhwY8OiF9w55CJtfTFMLo6l/nIWyAeMg0655jpqAg1zOMV8huGUwP5
         P9Ih8iR5W6aiW6SeNSvBumj6nikUUAu7HrEAWS2b7V8KlI5p5Ir7OssHytFkvCOtBYUT
         6oYifFVROYu96j9USJv4dAofjhUwEluKE7jGw7zRgnhoodmZhl5foTe6PZKkNRQ4OIBr
         cZZkF+7nKBxULZ+UNz0Stprz1Uv4TldiYa+ubXZj7crzt+J+c4XK3kTGrC1osPVyTAV8
         1CXGZ44yH+g5APYkAo9/ewOkafwAMU3NC6c0oQrPTRF3hmbBZEOR0hDq8kO4F93I17Sx
         1RWg==
X-Forwarded-Encrypted: i=1; AL+hErGi4LQI85XuulywTp1OryWM5m4/oPy+EouEY10RtIAb46S9n4saCtnIWVvs4Zyhwknw+x/GGQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHYBnDDxU4PT5Ppw3tbW+GEk77sgXdgl1/YdHryq3x3Lrcd/QzG
	xnKx+b2iuHxwYIk9TM5ASxSbB49+iGnrKtquTjb0gFK3Nh1KInjdJJM2TFg4xrr69B32RgnKjch
	Lr+KNvJB27aEL9GFujnWjBPgxRPllMkdpP7Mbi4iJIVykUHdSIFg0
X-Gm-Gg: AZFdTZfJocsXMVJg1EAO5CFdtDkILuJaYYAkQUaCI1kPlC6fYOV44I0wWaZ68JNwNKR
	zrXyKSmL0lB1q9RkoPUL1BZtVJF7P86DJ4sEq9Mjgvbz5fbMffy0PnYBd3/fs4XL1W+aEGDEFS5
	p4FdnxsTShjexdz+bEzkMBXI7tWqNmP9Qf7lhhwEKc5wg8KiA9+qUb6mzU0KVV75B30o6nCFt23
	R/vNhWYwIM+pnP5La2CNXLzURuGRlDnlb0AwApqapndmHGtr8a8qE5gOkelpH5uPqojyostFsse
	mgsSJiLAbceYbEwhCuAbFr/XW1NmVVhvR79csXLyhxiIzu/BMnR1rkrqhOdegBZh4UPADHjhlWi
	a/bXJOhSg6CvXrT2AQM3/dBz6EkU=
X-Received: by 2002:a17:90b:2804:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b5e063d909mr8929952a91.52.1796617974849;
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616ce05fdsm2484643a91.5.2026.12.06.20.32.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec 1/3] xfrm: iptfs: don't let the inner MTU wrap around
Date: Sun,  6 Dec 2026 21:32:54 -0700
Message-ID: <6ba19831-fe37-40f2-adf5-15b071c58025@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434170.3146.9884657168587090352@kernel.org>
References: <10ceac4a-a93a-4ed9-9ea5-356c931664fe@mid.andrii.net> <179601434170.3146.9884657168587090352@kernel.org>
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

Sashiko (netdev AI review) wrote:
> Only iptfs_get_inner_mtu() raises the new 0 return value to 1.
> iptfs_get_cur_pmtu() is the other caller, and it passes the raw value
> through:
[...]
> Would this put an MTU of 0 in the ICMP FRAG_NEEDED and PKT_TOOBIG
> messages and in the socket error queue? For the same SA,
> xfrm_state_mtu() reports 1.
[...]
> The packets are dropped either way, so only the reported value differs.
> Should iptfs_get_cur_pmtu() or iptfs_is_too_big() use the same "?: 1"
> floor so both paths report the same MTU?

Yes. With dont-frag and an outer MTU that leaves no room for data,
iptfs_output_collect() hands the 0 to iptfs_is_too_big(), which reports
it, while the get_inner_mtu callback gives 1 for the same SA. In v2
iptfs_is_too_big() reports the same floor. iptfs_get_cur_pmtu() has to
keep returning 0: without dont-frag, iptfs_output_queued() drops only
on the 0.

> This isn't a bug, but the kernel-doc above iptfs_get_inner_mtu() still
> says:
>
>  * Return: Correct MTU taking in to account the encap overhead.
>
> The function now also returns 1 when the outer MTU can't carry any data.

Right, v2 will say so.

Andrii Tereshchenko
