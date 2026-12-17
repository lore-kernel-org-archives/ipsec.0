Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480404;
	b=TELDSYjekUuSXtxgGBY+UsWmlzwkDovTtbuOQPBCdXNtmE+s5S2pGLTvYShMrvSJJ5Xq
	 WWT1/I24XGHcw64vXO+nLQwVDBrsb5BPlDXQXrkDEkMkPlTiFM8WnFOi8rqOnA08pRJ5b
	 5aymja4Bak65At/8qPTyoeCTYIEoMAweLbWu3dFbvfW1cvx50k0zLuh9g3Y3Eo7QyQldh
	 MbPFj0vstWcpIpf+J1MV/PPzLruvH7xLfQE07+c4BzY+C1jVWE89qIh3/UDy1WHVXwVp6
	 HalIvseoRUIFoeq/JAv7yy/feQkyKj1BowRof+rVP7BT1pUex5WmZ2h7yUlLeNj+LtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
	b=uNDWx3TVkCrySxp2JJZaze/EMEOZ0uG+2CqGtHxDzs89YeEkcOeRmS2ld9zPsOYbEy0A
	 IPjwX5b94sFZqkNdpONFAtwynRzFHbEXfVDa6BWfla3TcY8N/RM+gcAc/hAu0/qaZmEbN
	 GCOmGkCXTFPxbO656J3Agzb7mEfKJa9UrjSvi13g/bSKZaqMJAFudK3gEVsyp3dUdGhd/
	 f0DEWqFlwpj6w+HypkkzQ4uavfjZz/pkFrZeqw7Rh51XDvBZe214GWSIFx2VKGbnElvDj
	 SBh/yim7nMIDpsYrZ3sktyzK/7NSMILuNVP1wByvautw4X/ImtRiDIbiTIhygI4kbtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=FNv50XH3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A72606A322
	for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 04:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=FNv50XH3
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c560b2eaa55so52198266b.2
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 20:06:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797480403; cv=none;
        d=google.com; s=arc-20260327;
        b=I/xxk+zV1AsApnUYZt9rx3YYOV1yzAqR44Q4C5aSQBji5EfNi/UECtxuSbEU30kn9J
         MEq+plbEoS6KVNxu2Kwg8XSOojrCPyYNd+RAuX0acDV6gNzcX20Sl/9WDkkZTcn0GjGL
         DgnxsGQPZg0yoxC2OE4HsIMcEtOPRfWrMtWeoDKhOdY2JBhv9gd1u6erP3AnaYfl+LmQ
         vNVVK6meEBDMvGvzc6WlYnImfmc1qe9LTx77pHoCqCep4jF24tT9Yd5dDSufr17l/qHO
         LCViGCfVaJKya6KmCoQFim4PDu1KO6Tj9Rx2WpLXSqW7adwpLyySl8x6r51AtmCeBZRN
         Gafw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        fh=X96P9V816lqnpSmwysBzjvPjr1JaY2UIySEl0yXPR7o=;
        b=LrYXaCSW0L6G9ghGvAASyXnqavsKapQHAIDKxsetQSv8pitW3OosOn/0jCDKX3JZ35
         e7N7VA2xb4w21CItCamk2DMAiirotQMEjKQDctcOGJVqqfRXH0/yuOvtx3+6Ao7oYPoD
         DtVEuSV1lt2ZfAU2IvukPRbWP3hcaCnICdkaqJO/cvp4KmzKjJ5ZvLUBji0MIy4KTnMn
         kuEbKvyFVsCoMMGU6Dv2NEsb/4mm1YUQ2SGTVMvPqiP9WgPxQ3ZJwdTbiA3cXfMd2fSJ
         dTLnIZ0/D6+u9W0XfBbuMDQFAHHTUCESmh3Jfz7jJjdOqtu8icFH8zYm32syOnJxrl6v
         yJkw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797480403; x=1798085203; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=FNv50XH3DaML7sOrWg44nU2QCWz3e+clFcIP4uymRNtMB7ZBswehIU8UZRlUoCb7el
         krEMrP+FIHk0ENFUuFYTSkDM1VKVin50HdvAI2zLgBe0+EU3kd3khADgcVPfWNdcoOA6
         lGW/ovA5ZAGaROLS56WqeMPDmV5qFUJTMM17szuATsJrOLmZNz+qMSMLlzGeT9MSbSpf
         0j+f+UC9gc9k8DZk+UndHsI6/19VURQ/FGLxeAKZa3LoO7CQXvbT82Hag/yZdIeohBit
         G8wwXjkBsP770JAIf0HudjV3taBrn/qYAZo2sjl+5xviDo/ZPoVtkDfGlTppRAuOPkBh
         UGzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480403; x=1798085203;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=nwXyDNZ42RijGQPcI0lxs3u2+AjL+iPXa9z4f8INrIuLZkqpc56HFzyHb2Ym4SdJwr
         TECfPT1FM9hqfKPYXzOcmBKi+EaieWb1adiY6pWMzVOm/ZdBFkfM1hIkz+ztPh0bVPBx
         t4O9eFTzyD8SLQQoTJsqqqdtmG9nr/c41Hjzs585EkL6HyawvJg58Sk0cnr06aDQRFsf
         qd1cZji+G8eCoXJu74osCj529vmBDfc6gMmbU1hOtS5TReiDz3X7TJhjZfEiKvTXB8wQ
         VeTp/hfQcnPQOwUxmvYNz0TArGjtSgBLM5dm9wxlrs1TRuf0kIzwBUgml6qKE6DusHGC
         wkmw==
X-Forwarded-Encrypted: i=1; AL+hErE3Lfr6baQgC3ACaUeSP0GXRJrFliRQFcoVYFzyMuk0FdC4PAVk27inqRX3q1IpPdPUOvaquw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLr9XDT+CzBqgdhSF/cEgKCGg+Z9Fw48jQj2BgmankUK+d1keS
	QupfvOIePKJv+jdvlNYliUB/lIIh33UdGzOe5w6SPhLkDELBmJr2TR9WKl4H1FiZ64umwiQhNb+
	9D0D6v31mlD3lp/pP0K+PBwTKTdQyejxBomHwug2sTA==
X-Gm-Gg: AZFdTZfnnsafARS9l1D2XaudqO4holIwy4crIKmcrk8zEUUMY9ycD/JE2BiReiJYRlI
	syDG9MLpYxP25LCmdrJeafo0ESntT0FjEQwDW4MpK/FpaUIBgTRD3iI8d8Qcyfw4lV0os1h+tp7
	zoB0xpd4YFs19o6BUP2BF9yqTQCrBoTYk1U3TJ5AagCNl4hG8IT5FybbUoAjPUdxPqW3UGFmLRH
	8GSdKoOAOLI9difJB1Yn6QBlc4Tjd8P/16c1Ihka+1dk2F4dBp93YTjl/hZpE2+H6TjmuXATwee
	7IpCRcT6zUPtI1bEdp8X+hFegWIkG3QgGniqzd1PAm7h3grkPMUwNNbCG+JIKyCSHt5QYKp8SOw
	8R5sxNYEsE0ArG3WRbCPvrgNegbx5ohLozlbEuzvMfnBmjribipW1Fci0Z2bE2GSe/nFRimTD9A
	G1Xjl/p4LSwGb/oUo=
X-Received: by 2002:a17:907:c17:b0:c51:3b09:f7f8 with SMTP id
 a640c23a62f3a-c56a35bcdcemr33209966b.25.1797480402761; Wed, 16 Dec 2026
 20:06:42 -0800 (PST)
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-2-rmustafin@cloudlinux.com> <179743181455.3136.16247710532776431380@kernel.org>
In-Reply-To: <179743181455.3136.16247710532776431380@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 17 Dec 2026 11:06:31 +0700
X-Gm-Features: Aa3M54qsGsiRDEBhrW40Co3jtFWmxNWXjVrAtGp1G5AmaB1gWawUY8IRNn2hFrc
Message-ID: <CAG6=z5v6XYZaDaTEY9OdeDfYLycEk1DWn8w74YN=-6X_hxA+bQ@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add vxlan over xfrm tunnel
 MTU exceeded test
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > +     echo -e "$out" | grep -q -E "From fc00:2::2 icmp_seq=.* Packet too big: mtu=1360" || rc=1
>
> Does this grep see the Packet Too Big from the __xfrm6_output() branch
> that the companion fix changes?
> [ ... ]
> The test does reproduce the oops on an unfixed kernel. Could the commit
> message say what the test actually verifies? Alternatively, could the
> test check the PTB produced by the fixed path?

The test sends three oversized packets. Without the fix, the first one
triggers the oops. With the fix, it is dropped in ip6_fragment(), and the
Packet Too Big goes to s1 itself, the source of the vxlan packet. vxlan
does not notify host a on a routed interface, it only updates the MTU of
the route. The second packet exceeds that MTU, so s1 sends a Packet Too
Big to host a. This is the one the grep sees.

So the test verifies that s1 survives the first oversized packet and that
host a then gets the correct MTU.

The IPV6_DONTFRAG half of the fix is not covered, because vxlan does not
set this option on its socket.

Br,
Rustam
