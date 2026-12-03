Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290817;
	b=GKCY5T2X9FQoU12I95NhnE51NJKF/OQJ4mC7yIydO+mAPZa1IjsxnZjHh6wXtSnPS37e
	 RebXqEBEZSCgSwgGL6JY36ePM0bYAaHF5IOCme6SmdB0j0Qt9Ol5q2g3h0OTHsdoqIdly
	 DJW4yIYMMLn/87GBFIVr8OY1Dp4WIUOrhhumpMJkVJxF0MCZecCAr1HkbSO57Y8mXYjx4
	 WNjETUT9aDb2FmN4iwThKbWcrpU87+zqjaudWHvefeaMjrfrve5wiaVKclV75lOh8R46N
	 MJ7mF+FGyetN+TXfHV8ss89ySMhGJat/wf6uJ9dBw/HXLecE4lr6YyNyQXHOnDL8fnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
	b=rq4lTAIV88AhEhBTvAogwjka11Vc5BT0F3eezwVDMT4OzBGuYhUMc3OBva62rlkCa18O
	 whu69SUmKXHBWj/75/5/oVCMQ7W/gBJBjd2gmGIBnbaehUSgwPqJx2CU+HUyYNjL1GL6I
	 g/3t5iskeZqXPPQ3xy7Vg6eEO8sYZtue1+iFjEnmFolYmvUlcth5TScAAwImjqMHaPoPB
	 j5HqS2MZWmHTil37KA4jhAmO5pWIklnjySfucn2qRS68MQriDQgd3sIryqFXYE1ymUfEi
	 l5xg92HguuChly256HFmjN/ejrFY+ddwLaAkYOLYNx7bCO3RjhHnz1sxIB7Y7lAvWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=MuK7Kx3D;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F50606A332
	for <ipsec@lists.linux.dev>; Thu,  3 Dec 2026 09:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F50606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=MuK7Kx3D
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so13393365e9.0
        for <ipsec@lists.linux.dev>; Thu, 03 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796290816; x=1796895616; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=MuK7Kx3DKp590W7yL8obzc2kzGImje6SnVfQ9lR3fj1X+j7tG0P5ibcF7Av2Z2rmES
         XbXFpbqokqGzFWqz64ZveyN5bsWzUzY+KzSw3VhbGvehNcjc+NWFfnW9IqCm8LhRLNs8
         TM3M70GMkEPL/GNMEYZvuwiyMBdCkx4ReNLWVT3yhMcYnootnVnpMkzrRGaXsi/OBFwj
         km+lfGMs1OlmQqcAU0M20wwXXBphMx8CNYLmCzqmyBjG45Zv3/hFHRYM9eGr18QOmvTI
         0Nw1Oif5l6Ky2wGBWYTchmz4MMDnoEOd7bReTFkBsrWT2+g+Cbtbp67kWMQKUMJ0goQv
         pspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290816; x=1796895616;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=Jo+AAkBDFb6Wimgd7VYLB+7djNhH4iO7bcp3I8M4nYJrohV+MYwcNOY1K9uKPAdlzT
         UqRxKbMPuCtArNbEEbGXa8mAzYJTsi9ApStoYFJ9cEeldCEESA0WZz3PHkEvs9kijcle
         8c4NPTsfR6nS1eXI8J4gW6QPnBbA423VWjCM5KZGeDz/hukUInS2gXeuHXXlFczo3NpM
         dLaOX1Gqeesuih+cAkWAzvXQGDFIi8ujtfgJhxhiaBi/tQBqDQh7s/5PmT2yGRg3jRET
         YrRRo5aCWLWTjs74WU8TI1qx8QPHHryEjLos/uQ1qFrTBo9SwhwmeRqqOMXVnx2Rglcq
         vtmQ==
X-Forwarded-Encrypted: i=1; AL+hErEtizAhQqw4euE72zEpYpPddwz02WASgeqRY9r+qAHmPd0AOt20ym7EUkVCsw1cXTQuotoNOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9GivbHcwepfedTu6WAsc2zQ9h4TbCVjvThVPOItENj7Xp3vHUp
	GVWOx/BY55VpUL53F3krFtpDXO7lOZ5TGrjp0YUdaiHcmvfLuQ+xkJGi9hQY0u7fBBk=
X-Gm-Gg: AZFdTZdvQPI2qlDQC7h8jb0JM/bzjWg6hgzWdZs81L8qGhoduDkLp6uZnY8QyMnf36U
	AdNALyAlvd6jXRVOMy40MKj8xSp3ANg8m8OgvjdoPNgms8hVQRFDa8nWdw0Wb6xsCY1IFsZG8d+
	kJ4O1YOx6jVpAKdS6UMXkoJYZ4g/EZqQzgbwwHAdLSrJanbNdBIxoSP7yXCfpaNuJ42ArheiF+6
	fiGk1qGqn4U/qYpalp3X+EKdLiEQ/TAP+i/DE00lS+DQYS9IRLaeKDWI8XF45wt63PVFQcm4pkx
	ZCk8NBOq6oEJHAgYArDqV8pH+deDCAF2CsbtzlVTxPWsKwjxsmgXQoM4BJPIDVrKiVGih9i040o
	pPeh/ymSH2C46uLcaWFlemuG+4NjdstUBK9Z62on2u5S2Q1jRf2doCQGvHK3OuL0U3SH3MNqKK0
	eQ7SgKFeXM0VVTcwbkz/gSxNM74MmqsVEueSBi7mYTm2ZskyhVZByr3JSw56wJvUu8VPIkaaMAN
	RdGv2yQI8acENpdguTj1eQ+y2B/J/L+PXaIsmNXkng5rBPnH7VrUU65X6MTUOyDq6a+5EP9lmQO
	05murkyaGXXp8No4oOPSXUR9tMJ4+lcyYIZ+Oqm0EHQO+xJJiTEcWcrs4ZdwOu44dlkb6hUiRPo
	T/mST
X-Received: by 2002:a7b:cb42:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbe2ec4eddmr11993775e9.2.1796290815881;
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm66182145e9.5.2026.12.03.01.40.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Message-ID: <46e0e7bc-a521-464c-83ed-5e119696064f@6wind.com>
Date: Thu, 3 Dec 2026 10:40:14 +0100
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
Subject: Re: [PATCH ipsec v3 2/2] selftests: net: add a test for xfrm policy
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
 linux-kernel@vger.kernel.org
References: <cover.1796200887.git.ralf@mandelbit.com>
 <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 02/12/2026 à 09:52, Ralf Lici a écrit :> Check that a connected UDP socket
that cached its route through an allow
> policy stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
