Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984466;
	b=YyKbc6SC2bI4dJZdHGs0Lq4h3fSrPOiIGmJHRZt55DMh0zy0jgJatM+txN+v45kB7Tnx
	 Rop+dFnK2sloA/rbVctErTOGEOSs6oooNQdbuKpCTDZ5vPgC3WKWKqrzH+AbFEEb8DW6i
	 u73rEj8xzM4PvxfZaqvUJ0iO1GMI6uXEZ3JZemZ0WAgsLgrzupyMjMvovAxZ+w3XerQwH
	 emYDYKcAtkwDbxxGlYFdrC+9JFXHdQQVoyewDuqBkVUl+PUBLzpvaaGRwmlqWW2vWOXbj
	 j30GqgIJrphGnE98Jgu04HWzOUXedFv29j5L4yqZYswDnlHGZy73p7EFwLbbaAsyv0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
	b=TYHjcAUUlClrzvjAtRS/TPu9MH1g8prVTwUmm7n61l5ShaHZ9aA3VSYrlNYoqnDNdC97
	 do6ZTkGxt96SM3dTTjdhT9zo9CMgC7lbyW3gO542EffunFsMmkvvoaa/TzCkGhn2X9erk
	 uFmcQcAwTquwOYtpjdOhcR0F6pb5fDY3d1zZbwmL1bFCTok90VXOaQ0gtDqMakYl8mgGP
	 mkGpUlLHUYQDTib049F8uwYaJVB8dBpyskTfhdmBl1KmWzSv9J2BcmlaJn8XvCZcq619M
	 f8i8uFkVFb6MTlroeCMH2ryhLGzL7wPq9tu5mrMWNBM5/CGPH9O23yF94RqathILUTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=RcqCyucc;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BD2606A31C
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 20:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BD2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=RcqCyucc
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-385c497bf94so12177640eec.1
        for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 12:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795984465; x=1796589265; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=RcqCyuccHvXAQKnp+7H2MP0iINHr5MIbmPFpqqNRHqXd7vkSUk8vgLKiELb+Rrjhry
         nglyNyNelY2dLQny8/L7LCGCF6rV/jZVJTrXUiDjKJMtr99gqKLg9ngNxw6shxLPkoyR
         yc7kM+aOfEpyYwSQ4PN8tA8ZJ1Kp5F98Qc846XEPtvGkrxWx92QQBTlHojRs9sZE6jrD
         4aR7XdAsJqu2U513T0JconicVCZIBGWtKvboglQBj3rAWqvdayzMBEOU6nhLeBiqG+rF
         D+KCZhleNkPts/BP4rccv6AH2n9r9JV3km/RRqRAVd99G/u64u0dxnq/A8AcqgsAx/C3
         Ygww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984465; x=1796589265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=QMKuNt38oyj8iii7BAWxg4tBfS7LRHjktx+mqCaLUtPhsjmE+7qtQCDhKOaHxRHFxT
         sQmuIXQmvtMDcd4kxs4eBkj1vF5iB2mjjxKxDjH8MtmcJc5hVAxUc1SfMqH6rZJ0Ux1S
         b7+zOyIgeBpSYtlVFryt16KWG8TRUiI3BXKNAKPZg9E/GxtzCzgHJmP8kSumG0O2S/+d
         dayi0ZFqV0jgVCAQgQP7srfBtXMe8mSrR7ikFIGzUmTYDalicllPZWGw9X+7TYTDLdl4
         K73fZKA4lNCHAWIhxyljRkqhv4Hklm1HVy5vzuE+pwVXLlqYsDYh0EeOvBrsMI/5okev
         lYfw==
X-Forwarded-Encrypted: i=1; AL+hErGw4kCK70giwK2qrdE2Kx7Q8luvNKMlsAzYcf1YsXS0XI08JU/hVE8C/W+/2/xfel0prClrag==@lists.linux.dev
X-Gm-Message-State: APuU4Z/z1dNmxqtiGgDmJ0tTr13lOg0iGl81255lZBFznn+9OnaSzqfT
	47tmZbQN1DlqstnQAdfGwBbvAE7je/YwQnlz6mir11C78jo8lGayj5Cy3dqUbtqqqLcinSBqmRQ
	I5Y5ZbcI9sysM7dD0NHE5gblMz2Q6PDVab4pNnjnd5l5FCn8r/wzp
X-Gm-Gg: AZFdTZdnCdcrzThgCvhV3xKW24QzEM+m17Qq3p3FTB3bvLgx4UYN9O8pWweeMBpaIN9
	EMy991NGCNYIaVVMk5t0LbCmurHk39EaEA+ZVijbXksicH2xTbh+7hx31gk4aVyGh0qeT0GkBCd
	qR+7gz/etoY2jd4eBJima7fEy43sKManrpjdPT/WT9oujf5aHqHO5MzAf1LXR1FqzCdGiKO0xRh
	v9POsvfpaELvSltuGahGlhMicoHGvpa6txbyT7IM2EmqsKYnkBDyuPcQ3Xgb+VfFXGmzV3xQBKz
	0rwMivii1oPUrs2eYAmKMRFjBeI+D20qCkBI+QCnvBqGXpFVCOQKnemXnWIGHE1va27x4tWdqo5
	WOD9RvDlTQAvIlYmq3Z055ubis0Y=
X-Received: by 2002:a05:7301:fd06:b0:369:f05d:6c5c with SMTP id 5a478bee46e88-3856f549471mr30537328eec.28.1795984464677;
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385667decddsm5163204eec.9.2026.11.29.12.34.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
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
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm/compat: pass on the translated length of a socket policy
Date: Sun, 29 Nov 2026 13:34:21 -0700
Message-ID: <e1f89dcb-9236-4232-814e-7504205508b1@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
References: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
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

The netdev AI review [1] raised two older issues, outside this patch.
Adding Willem de Bruijn, whom I missed in the Cc.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue and was not introduced by this patch. Does
> this translation also run for x32 tasks, whose layout already matches the
> 64-bit one?
[...]
> Would compat_need_64bit_alignment_fixup() be the better gate here? On x86
> it is in_ia32_syscall, and net/ethtool/ioctl.c already uses it.

Yes, confirmed on ipsec master with X86_X32_ABI=y: x32 requests are
translated as i386 ones, so their SA and socket policy requests are
refused and a NEWPOLICY loses its template. Gating on
compat_need_64bit_alignment_fixup() fixes it.
x32 readers of dumps and notifications also get the i386 layout, through
af_netlink's compat copy; both fixes will come with the other xfrm
compat fixes.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue, but should this translation be limited to
> IP_XFRM_POLICY and IPV6_XFRM_POLICY?
[...]
> As a result, a compat task's PF_KEY socket policy shorter than 164 bytes
> is refused before any key manager sees it:
[...]
> The gap came in with 96392ee5a13b. That commit replaced the
> in_compat_syscall() -EOPNOTSUPP refusal for all optnames with the
> xfrm-format translator. Could an optname check be added to this fix?

Yes, it should. I have that fix ready as a separate patch, which runs
the translator only for IP_XFRM_POLICY and IPV6_XFRM_POLICY, and will
post it with the other xfrm compat fixes rather than fold it in here,
as it is a different bug.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/5249741d-fa84-4d54-bf77-45f48dbbb169%40mid.andrii.net

Andrii Tereshchenko
