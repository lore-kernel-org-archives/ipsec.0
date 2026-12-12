Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093044;
	b=h4tYLRXAKgQnSZh36sD8VAsdtTjIcNKGlpO4XciqEcypN9mNUgirXOzn5v7F2LrZA4Ly
	 l2xQ/E67UajCd1SyOUvi+htlzMXvgf1MoCI9DEIYdw2x9z0HSC1es0TZ9w7pSueCozZvJ
	 Uc4VwHFUbf/CpQP4PjXp+oQ7A5U/eltxsiMbr3PslzN2Tx1FcEKyUbJxqyj/p3aMGtQ9b
	 O2TA+kVri6XUq6y4RAQjwDumzJ1H07c9MyukzUH43FxW22tR8MpBNJisrW6x+k+cQKA+y
	 u+NEZGRnz5bkr+vv/SXlUjR+ttv33LHspWgsSiDm0AVpq+gvUjtqVoZyEiGzidlh36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VOcp9wGIbchIcIRoijzIN8rE56xHxDfj5vd7rRqIz5c=;
	b=BkX9nKvVu+r4dgxppqgtka6dOLAe4LaAUa0LajvsB4SCGNvfyTvETGtDCI+a5MTsru2+
	 fUzWM3I3Ao18uVGZP9dqk+DRUucOPWZRQaI9lbt3M9m0yfeQ5d2zS2HBYnuHfG0bhq1+8
	 rTMZkwN9NPeIVSRiwlIkuEJvd7/ujn22kb3HdFyYkhqw5ujBesfoFdPY9XWV+rZVC+4nK
	 fL+MaasNvuIQC5gvirMXiYZBxciNhZREh9584yKA3mbImQBC4lk5fqk6oylX/RWEASWpc
	 ZnYrCqqnWiDwbsaqNiN9DG41aDYlUk8Mvov9TYTppHeZew6a1VJBdR03Sk+X65O72Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eXCyqo+8;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9FE606A31D
	for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 16:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eXCyqo+8
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525b413cceso286517866b.1
        for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 08:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093043; x=1797697843; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VOcp9wGIbchIcIRoijzIN8rE56xHxDfj5vd7rRqIz5c=;
        b=eXCyqo+8wtqS4feACd9iLjtca09+i+8HHGbUVtDoGWIOdVIKA0zruTZCmdGDtJDrxe
         c2fMsqvw8IyAwjKEE8hE1d8mIklqv841/PbGgmBoqKKpVFY/f+S7I7s1hhjo8qtFcSXM
         iU5+zSxo4wT/V+N7V2SyDSIBdtNhIQo04C4F/LYavZWLLe+d7Nza1dwgKlvNwSeXfVBd
         QZ9Dom4Jy6Bl6HeXuEFMjMnQy0h9wi0X/RNjaAWMZ8PYKnLraAjZJDYmTNqNt93oE3R7
         vmEv7yh11i3tm0rRM9eotwR8QpoF5DUYIkHqFExbTZ8FYyP2sAHd7+pvDuGQxvZ3iFYo
         D5Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093043; x=1797697843;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOcp9wGIbchIcIRoijzIN8rE56xHxDfj5vd7rRqIz5c=;
        b=kvZX6nq3QrpShXVGYJwRk/n2F33fTCJX1UXMy8DDs122bv84AjD5OWDeDm6MsmqI4y
         nOHurgGZPeeIin4TtTumrK6Q7/3AODCu/JjnkHUvxhBZfwikVs1Ue6rz0ECzo1h0/BxE
         7SvZrmrJX0Pk9ydf6o6krdmz91njfj07x0kl9jIfFVmgRHIfqnBU9q5bG93XqlSh6faC
         Gv9VgmOCcF7PXBPzfPrmytrX9QKpGJXN6mO/w/M6A40KghFb/tgVtwL/n37IfOJ/7vpC
         Za4ARjAhb8NqqdA9toOiSiCHq1jO+rcBlJhsGU4clzOo2P6D1y+OEOw4AidPAQFFMciQ
         44GQ==
X-Forwarded-Encrypted: i=1; AL+hErFGMiw4/N5U53yT0FvCHHRqfjCUyoe+pSW706WR37tue+kUTZchmTNJV4XILSRraqBVXNjKHA==@lists.linux.dev
X-Gm-Message-State: APuU4Z92zYgifmP9QR9DKnKPh6/cd7W0NLonYKhl+1XW4eEUYPLlH7j8
	laF+mv42bDLjSUOSAE6AqhGHOR2YTY7vuhwsQoRG0otAn5N7kdnJhtiUfe+bmpq3juVt0b2gUlT
	okK+MlIQ3
X-Gm-Gg: AZFdTZcOw2+Da9VJF9Eu27/zB9ipUgNxWzcZB/En/coAvNLxeMN+Sa1irD5vdD0X1jh
	QKhMc3c5H5WmwwIs1SqridERDp/ml39yjPAB3gqfki16+/oVtPtoyyw2OKQFho8z19DUwXv7oar
	zeljBdYLwb+JATvBUpo1bv8w6wyiHGtWLXd4z9lWmgwVvnl7fHhqFoXtuud3TfP2Zc3V1M7Mzag
	0LRa+uuFhny5fTyD0xnsgTZAqSGZSN/m5sHwT+irwEz4YruO58VO1OA6kvrMpYCBiAY5EAk70wB
	eXxWWS07SH+FmHuPAKeyvwLudoCsTLzQmxxUE9E1Bd4GMTy/sMdSvGphZDU9Mk4UWxaf4eM6BiK
	KyikQEEAIeqOz62glowtuGREYsf/K8GU75Jo6vWFZ6k5X6d7JHtPiiSWet3puaKZ9w/HPAFAEx9
	mf8sPylwl5W9l6S+uKllv+o9LAgtE/TDyJ+sK8sQDyvuxbXlQUa9vzJeTi6Ir8Zo1dZT5UgD63z
	+PXELTG4/TSxw+BzklslCk+RNH5Pjp+sduQg8OIfWH+HIQCtopSb0Q8FyQaROXeinKSKzFFzHCt
	Xb0m0uhvv9bUgkirlEkuVuqRyhq0nttVwy1dgY/C3G92NPUNA2PncJiGQFDymAPLbPjs2Sqv0uQ
	maK7q8Akbs34g95Afh7zQxuME2vbIo7cfO73GLAHuBbAopBqqaUHux7KsqqJo/WE+RCCeeocXQ7
	Hs1XasjMWedwg0LNHvTm796abGEaywdVT5tIdhJ0Tfnlh9xlQoO6ztM1j5toZn3tqGgVNEjqjMn
	cC3NWzPD6ntN4j2He2jB+93JjDxokrFihPMuSh4VnMu8RaQnveY97ll35fqOu2lDA7rDF9e630x
	Ip1aiWykv3c=
X-Received: by 2002:a17:907:d94:b0:c50:a7c8:9541 with SMTP id a640c23a62f3a-c55ed836334mr132678066b.2.1797093043001;
        Sat, 12 Dec 2026 08:30:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm206064566b.23.2026.12.12.08.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:30:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: antony@phenome.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	cratiu@nvidia.com,
	ilant@mellanox.com,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:30:41 +0100
Message-ID: <20261212163041.3651192-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axgGzLV0O8LfSqWz@bern>
References: <20261206230503.627379-1-julius@bairaktaris.de> <axgGzLV0O8LfSqWz@bern>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 02:31:56PM +0100, Antony Antony wrote:
> Do you have a testcase? would you like to share it?

Yes. The one behind v1 was a QEMU script outside the tree that pushed
GRO-merged TCP into a BEET SA, once with a netdevsim offload device
and once without one.

> Is it something to add tools/testing/selftests/net/xfrm_state.sh? Would
> it fit into that test script model? with software offload.

It fits. v2 adds beet_gso_ipv4 and beet_gso_ipv6 to xfrm_state.sh as
patch 2/2, without an offload device: s1 forwards a TCP stream from a
into a BEET SA and the ESP GSO path runs in software. BEET takes the
inner addresses from the selector, so these cases use host selectors
for a and b. TCP completes on an unfixed kernel through
retransmissions, so the case checks that s1 drops nothing on its
egress device, besides the data reaching b through the SA. Without
patch 1 both cases fail in 3 of 3 runs, with it they pass. v2 goes to
ipsec-next, since the bug was reproduced only in QEMU:
https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

Julius
