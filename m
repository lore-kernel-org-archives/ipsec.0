Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587387;
	b=HKfBvTknH5yGNjLVBo/FXbdumWbfncHO65rJKMpH6mQvtLDTnb+B9FH2/gAB5S4de5Wt
	 VT3d64EDvTHoT1ay4h2dYv3N72Nikgt42kAJfxm+SVCoisb1z/T396Nba6BsWC+U8pMsL
	 K6YNI/8c53BBMpwM7ig6Vb7HlLqy7irgzmg7GHMKkz0+YPp6s3blph9Kfpp8wdheLbQ8A
	 jeRQ18+rMbzDpjveU8n0BwEQJcYJ0mv4Uh24jJNCWGi3PLz2GrIbJ/vzpMQKsP7o0qzbq
	 GFxDCT+0DihEw05qgHG6kYy0BVZrQGA/RNAV+wMIxTwNQFkZzH2LZIk8boZYR828tww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
	b=EDDmKSxTbcinPpJxUS4W993UCHJA2+YKtOFTCpYjlwDqAr9ohDmV+HgyuSU9qtOas7eL
	 hNkMQHM1ap4rwrFiS5q6eHirl8Wj9OkK8Fm2exiD3h8u1WAEK93M7rrdAcwVa5e3PoFci
	 Crejjwo1tGkXOrB1OTUZUyGLrpsOoK1RlBYSst8kR2eONmITZ/WywryXwkyx1OnBS8SNE
	 vnz6hV64EMtwY9seWoYUtt3ZWKXx+sTdEXLytBzH45d/Dt730oTzSbneBi6iUbRGnt4NQ
	 qpxkhCEtRWm0127Ot3+8uUgp0yjJj2ceMYZolMBp+ohvLxzaKRcglImRopsMezFBMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=SPf6+SmQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155CE606A32E
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 09:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155CE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=SPf6+SmQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4e4b1b79cbcso102972f8f.3
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 01:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797587385; x=1798192185; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=SPf6+SmQ1gV2KORULWgoyXablwxkKfVvDADJ73Uo2IZJGD2FwLdK+knO0Z6ziQtach
         RtfwHtPqwkXXuoLgVldtWD+jueDojWQizBuzonY7txtzETj3G1uU+IcENcveMe2MBeCm
         immCpZ7G71pM5Hq91Voi5Yxs8yCyCTBJPOrEq9Ga+z/YOIp9pbCXcbGgCnCKI6IpBqVO
         as9vVGfN/9R2CgLKvXNspXK+4dM0+O95hyHTvQzj8ot+mhjhqQXLee1VGdxxmPhjWki8
         yUVEbmG2t+hKrmpbhfGqiPigCXaODmoZQqNa7elVyQEPj0O+InKyxcXa2J8QhRXx/JEX
         Y3GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587385; x=1798192185;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=sL9qoRHDTcscg5Qjyiw3zn93foSxFAeuQthRbPhVxvJ0+onHl4LUELmEVsQTFMKyVS
         nYkw5wsadcwWjVIpE0CMX3Tjp20CVeJFLwEsgfHeZtvNV7bmCg/vnrd4UYDk5vA/2cQN
         Gx5uGDPj7uwHKZ5EUUvpPFG73en5siaA4ZSp8LreUfQBRXx7pYD9soihe4EfZ5rgVHUL
         V4X8YZ6R7nQQ4W/LcqlR2LJfmBMAiUukwFs7xQzKuuLPjqhmrrG/IJOwUBLEnQbmDA1w
         wqmMqvYid9Ajnc2QW6Z8GA/TWB7czl9y2Q7D0ITOnx4XFjZxT/st+YHjKD+3rZTRTA0M
         goHA==
X-Forwarded-Encrypted: i=1; AL+hErEJASNlaj7BaFRN8FTcqBqmSfS0nIRLKoJSOyasx76MrgRGnfqUanCV7+IsBpEzhAfRLVN0Qw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSaGGJOL243jgo7EoYApVdqiRAtyW/ZrJ//ZFAOM9g65z78QGS
	vcE5oK26KftLsHIazpSCyPid6wNZT0R3RBEwAzzCQ8HijexeLxhSgghLV3DFqiiCDPg=
X-Gm-Gg: AZFdTZcmxyln71F3ZXNc2t2D8/EmvXzW37k744JG1fd9upAFnpeSZgquVjFcKRB4iKH
	qN3tFAvCOr1tka24zLJJUJBZgeF9iGwW+/6ANslK8MRsGpxaKU5+HkIJe9TyX3dcPweCH2gdTv7
	xMoFft0Lis7COEdT0XaQmXDFJv2ftBqSS8z3N3JjAJo5v+VCskWIjqnU99doTMwOCvpaZX/dt7Q
	Opn42uo5ISkXeJg86CfZwagU7Y4jWdtarjby5zRQQJqigtOIDxwk2GuXX5d5W+GLQtVKM75aK4C
	zmnH1j5zFblMeVa56NG65D+sTohiIpc124w2YSP8Oo1hAhEeYb/MRcgglxQl3khdgiabvZxwPbr
	nbAP+nBNWHYKebYoWU0y10qRGUpM/qMzWqE7Zv2k7PfsOUM3zleZyw/rzTQO30mpeP/I4C4ch/N
	z/6xH1Gaqfb/ciaJw65pryerErH467Bc/cd8pZXJabRDSA61EhNRi3UuHbE4gAfSxJVKzxsUxFP
	J1FJOBqgNH95I9Z4cHN7Ji5f0e2LUqwpA6LaYrgkz9b418DoVjRd0DyeGfu/FEGyuMlAoK7baLH
	2saYEjpbBzRKm5RP5HS8VCyMBkGK1uKFh+ER6JEricMpUEa3mvV5zU/fZOHliDykvo0G4+7uGpQ
	rliogpBZzt1Sd8jFCHnTbCEqsbR1GZOnp5Eh+xUcnHJJSEBNW
X-Received: by 2002:a05:6000:24c1:b0:4e9:c2c3:9a67 with SMTP id ffacd0b85a97d-4ec1e13e517mr8511931f8f.4.1797587385472;
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19799717f8f.19.2026.12.18.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Message-ID: <10beb8e8-a00f-41ec-93b6-9d57006bda8d@6wind.com>
Date: Fri, 18 Dec 2026 10:49:44 +0100
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec-next v5] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <20261217100133.209580-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261217100133.209580-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 17/12/2026 à 11:01, Ralf Lici a écrit :> Check that a socket that cached its
route while an allow policy matched
> its flow stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
