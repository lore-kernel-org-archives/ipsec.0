Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004336;
	b=rUUditThAqiLRyD7gciUYBA5hgWkzdH7t4SFIFpveVvLwpCZBQFyTu8381KyKkf+hrxL
	 mufd7hoZL0znOWpruV+WQYbLopbyV8WnF5m+kmdoPT1mX/55m0WpJQDaMSE/yJKAXbltJ
	 X4qFRqVwKT90rbHAZnUUwEh0hqq5/EWZNIiB31HIVx3w/GOpbOLkz54mu4AWHUXaSczHr
	 TTqKruAFALgfpS1ZcZx6i/xPzlOSkHvA6INXSZqEjRHO052bEacip+cHJIT20igNhiTn7
	 S7ABvMYziqjvR7c4jxbhutsZeJ3yRmPx4TR7ofGI+Z03BLX8SissWDHYOSs3FWhPrVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EZUHNOKVxxvyPbVALTYSeXafb3a3H80gYTGVGdoKnEE=;
	b=3aBPui5KDV+7pXA2Nbpm0DC8dRTFLHTx1b+oFwGGOttzRIREVZVhnQ/aD77LSjlKzkoq
	 1dnPCydUSYGJE0nnVqxfFH3UrM5yOEdiE2ihKM2YTHGMXdcFFrlAe7EXuYvj1tD8aILRU
	 aApy54yopd0ukJM5RTJ6jETurPcQFUMp16ujHhKjyMeklj3ypB4qYuzCUHIp0wxOV7Dq3
	 IyQOuuUhsnZF4WeSgfrr2OoVuXrKN9ogwFI47yZS7Tul1asZpxTmiVhGQLPLFock+Iq5r
	 klPXy+blhcXZ9JkhM+Vl70dEqkPqV0mWG1+sc4mSJ01k1vnVRdud136ixYOC1kOxy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=OmiSLsEs;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CCD606A31C
	for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 02:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CCD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=OmiSLsEs
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cdb9f760337so5228811a12.0
        for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 18:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796004335; x=1796609135; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZUHNOKVxxvyPbVALTYSeXafb3a3H80gYTGVGdoKnEE=;
        b=OmiSLsEsk1EerufDECcfK+nss4So8mqeTpBlyLYcv8sdC5NxHl7I5En7E/97eH5tdw
         yErNxOIAPlJp7MQB2fTnB1pKrnXhemp/bMipZWFm9ksTCLOqG7PpnnxY6jAQADRZlacG
         003V8QGnJgAn7W3fg/5VwuNiNw+wRVcxEHi+xDCd97UpTcmaeX3ze76JvNOqgAZqV3l0
         z0HqLrbvECwlmmiCxrcK00vs1bItf9i0HHrWlADLJpbwl1CZGYPTBuoBuVAd7S2r1dwb
         j6GWE6xU/aeZ0f4HVfn7e5VnlKE0pcKhOnaslGr5xXbAO3j82j35GO/ykW/q2PKBT/aR
         EuWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004335; x=1796609135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZUHNOKVxxvyPbVALTYSeXafb3a3H80gYTGVGdoKnEE=;
        b=Pgwm4X4wQZrgMC5kqVPPxkd754DCvuRTgUs2Uj1GOGRtElQeRAa3EvcT5vYjc/23P4
         cwYNt7QvUllOCOltsl/tia57hzodIijrJvdtuvgwGY1RxZk4nYyib2v7GK227dx/MSFE
         lqZ4bDFCsXM052bwYFlAQ28O57qpJlX7f0ro5FdnRBBc9K3ay+M4lRStImVZkg0SpuUr
         0xLoVud3A+uexz5DKp7CO9NXB9AnwBw1RLsU4/dDZuoKjlbwPC3gdhVoiJxcWJz91+nR
         GkE/DYmZ5gW4PtwDidGaEgQpfIu0fOH48/yOkM+VWqJH6gkWzLecN/vcqMMsU4nv3zrw
         i6kQ==
X-Forwarded-Encrypted: i=1; AL+hErE8ZYvsl7YjxPMrgFShe79rjd9A22QFIu5tjgnSBf4UM5EJYMPy9jC+Kdr7ENgly6z9x5TgDw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9EhqcuICLehuncOhafnj6r81aJ+AfZd8if7HbRKQ2XRlyc1pSH
	EX0AxI1X50fgsPljKQ0Me0lqXlgAzHCVBvUqP1wyuamgSgH5YkbY8Euz44KQIO29887tRPMxFtx
	DFSsChDE2dfRSYjPps7jQDctKBnczm5aEj/+43nzHDjAFuOG4al7u
X-Gm-Gg: AZFdTZd6aqee0BTcZMv7ueJBtX+KZO3+Pq60SkvfMvEEbsjt88NjF5I3k9AjgoqWDqZ
	dB87EatH4kS1BiQEtntrwWKUg/N6V87WDhD5HOLUHCI1nhpbfq2dc5vCLmgtq1iTqUTh1HerT/h
	KpEqNaXwRANXBhCJEoVgSKVUhFfEZtNsh5epY1hpsABt772/vFWdFz0hWLozLsnct6OZV9jzWQR
	bYvFxynS/x4mlyp/aRbX/Tj+nXG3VSeF3jLKzoZCVrzEnqjrBe7cgyHMDHDhY4t/nPbyQKJUjjh
	TrXw54RsXPQyv0/atQ+dFf96FzZR4KiK57iM77HHOJ6I/hR7CeV4c5zDggJ2A1I6KEmCk/DUc8B
	jEmqzGikbBBxBovB3QGktzXLPUTI=
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b41c981a67mr21876538a91.41.1796004335125;
        Sun, 29 Nov 2026 18:05:35 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac84fd5sm21885316a91.2.2026.11.29.18.05.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:05:35 -0800 (PST)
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
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzkaller@googlegroups.com
Subject: Re: [PATCH ipsec] xfrm: policy: avoid an undefined shift when testing the auth algorithm
Date: Sun, 29 Nov 2026 19:05:35 -0700
Message-ID: <715d488f-594d-4eac-950a-1aeabdecec1e@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179593186284.3146.17226586054560246501@kernel.org>
References: <928a3d63-eb17-4192-8952-a9a74a89c5f9@mid.andrii.net> <179593186284.3146.17226586054560246501@kernel.org>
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
> On x86 and arm64, does this change which inbound digest_null SAs pass the
> template check?
[...]
> Could tmpl->aalgos == ~0U also be treated as allowing any aalgo? That would
> still avoid the out-of-range shift and would keep the "all auth algorithms"
> meaning.

Yes, it does, in one case, and "no functional change" below the --- was
wrong. The test runs only when the template does not allow all
algorithms (allalgs is 0). For a digest_null SA (SADB_X_AALG_NULL,
251), the old code tests bit 27 of aalgos on x86, where the compiled
check is a bt on a 32-bit register (bit number modulo 32, and
251 = 7 * 32 + 27), and on arm64, where the shift count is also taken
modulo 32. On 32-bit ARM, PowerPC and s390 the shift gives 0. So on x86
and arm64 a template installed with XFRM_MSG_NEWPOLICY, or as a socket
policy, with bit 27 of aalgos set (in practice aalgos = ~0) and a
restricted ealgos or calgos accepted inbound digest_null SAs, and with
this patch it refuses them. Templates from iproute2 and PF_KEY have all
three masks at ~0 (allalgs) and do not reach the shift, before or
after.

I would rather not give ~0 a meaning of its own, though:

- aalgos is a mask of algorithm IDs, bit n for ID n, and nothing in the
  UAPI or the code says ~0 means more than IDs 0 to 31. The one "any
  algorithm" the code defines is allalgs, set in copy_templates() when
  all three masks are ~0.
- digest_null was admitted by an out-of-range shift, so by bit 27,
  which names no algorithm, and only on some architectures. A template
  with any other mask that has bit 27 set admitted it too.
- af_key.c has treated an ID outside the mask as not set since
  f398035f2dec ("[IPSEC]: Avoid undefined shift operation when testing
  algorithm ID") in 2007, and 32-bit ARM, PowerPC and s390 have always
  refused it here. The patch makes x86 and arm64 do the same.
- digest_null gives no integrity protection. When a template restricts
  the algorithms, refusing an SA that no bit of the mask names is the
  safer reading; a policy that wants any algorithm, digest_null
  included, sets all three masks to ~0.

Steffen, if you want the behaviour change in the git history, I'll send
a v2 with the same code and the note moved above the --- in place of
"no functional change".

Andrii Tereshchenko
