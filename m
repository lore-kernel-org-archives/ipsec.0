Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350135;
	b=bJAzMjcDbU/APxRyBq/DpdjnnTF16v1DncDei4d4lxKcSN9VR/buP8w0iJvaZFrqcYb6
	 vcDm0bRZjbky8PTScOdTPhPs97b4nfsQZa+GZrHmIW5Ga7WJAeO0VkYYPtvpY3vcDgR4Q
	 AF8/4wMNnLQQAMseXA7KcHxdwTNkbhOeRZXKp1G7kXx12dgnMiSz9P62pZlunoGFBgHC8
	 NbAb1Nw9dPOLY2CrDul9eGHNzyY33xqe8R3dgZf2UXhWqy0kd2fhSnhsPybSyrv0OdsAl
	 QNzWJNZ3jBB1CwTWoU8WC1gmOT9XIHyDJ8QqgQzrMksDLENKdCv+afBl5TFVAMQEXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
	b=q8oXlCq3fUqCi0KTpptt8aFkdZeMOPlvdTvhW4Eq7BIE6Iib5FhW06ynxSuunb72RIP4
	 jIfYf3IRJszCXqAyxjvodBu2Dbck+8n/Vq3nzFl5QrhH2UsIzlJ54H5zZyfu7I5nr3ZW7
	 Z8LOnZ8gdTb3gpGgk5XadeCCy0GyPNThy4e3N4wE4HD9VKxUupRa/1iKnoVRAeNtfyxck
	 X5g+yDP9hRgcYz71oB1qUONZXEnmOsvmfwfI1mNcnuSrw9IuMi+AhdhNrWKmaQQbOficE
	 2LHy1MiMKQSWCYc5IQ4n0ZhUVqvxmAyfnEnoeFWn+GwzqWwrPCfAnhJ/U3m5NA90Rvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=PWLwZw36;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403BA606A321
	for <ipsec@lists.linux.dev>; Tue, 15 Dec 2026 15:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=PWLwZw36
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8b06f6feso556715e9.1
        for <ipsec@lists.linux.dev>; Tue, 15 Dec 2026 07:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797350131; x=1797954931; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
        b=PWLwZw36B8Ucqr8exdAfHofv6+Je/YjFdsvKOUtDqaJaJ2UzMFoqeErmTTNBk5D/qC
         1iCT1if/FwqxgEBcGBzjnBZa9Ad7/y/LlUwQ/G5G9V/EtEKjuRY1JVAuwLV+8JKzlLSw
         LbGpGWgt+AbEvVQ2BBtXtCNzNevLuzj7+igPKhiTe/kDl5o1GHXooCNvMzbewTs7h7iu
         graGYNK3KMGYP8ONRM5LWo/SnEyUKtnXkt+WVyAO4PltI7cN0j6TGtsmha3EAfQCRgIm
         yfqBjgKBcS3XKzAlJezqSbecuV/nROBCNoootR3Nv5lA6GVUAWB/9uPwQPmB/U6o4WAa
         NP8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350131; x=1797954931;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
        b=gU7wL/VAsrAvQyUikqvUqTL9X/bbH/gkRVCFeyrG++IFIoakqdcq/s5lC5Q24Ccyr5
         GaSdmLOkVeUZXqA+6XdCh8qHMbCcovBBAx9/5Cf1o3HPMfmyye/Mht+PAx6OT4Ny34mY
         LHEg3ieMzHqTZNrET6bualkLnsR9bvu+v572Rww2RUC5weyoik7YbD1I1VvUmcdkC1Jv
         aBjVUNFMzDVo0F8wAJV6nin3JgSOsU/5fTa0VGcnJgC/tb0oNjXJR6djkpFnEP2pWTyt
         Tj7oBeyOKwmI8PwJYe4jLiw04IDEayfY1w3DQr2TZSbLVNpre2DehyMxMT6ifFpA1WDF
         2YyQ==
X-Forwarded-Encrypted: i=1; AL+hErEO1tYqIzsvvT41SfgzjPDV/IoUi62pn1rAbKhyisy+IGRtDTcGRBIIX1rcMjZ4FSrHTy2Wzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHx3VpkXhC2BeqzxKTjdjUDrxib5VODDNigZO4R/NKky8b3CdtX
	SwtEoZnBXgRj3BjaySEFbunbS7dXXc16sa/exaAmZONkbllN4BKLnaYmId18//BK+cc=
X-Gm-Gg: AZFdTZcBf6/HbYJYEMw8dH3ckJuiaEtL9xQ7KNROmRRGcbgpcE1HACoZGtXTBC9eWK5
	xb4zTNzYwawPRn/vo1SGj9gZZe7mTknmI+KkH7177TzWnSailsbWTCex+oZHSCs+UZ0HqSFpITW
	clKcIXB18h+40JFWSBX0fMxlqVBxbr+cuP9Bn/CHp+TKMDqGHMnegg8bpy6ZsQPPZ5vYN4fsKbk
	Kh26xvI0OuBqGWgdnbVl66ElhOFxjWutBH0OFWPPEW5GTPtpEcswzU59kfLh35KKAkMXV2kDr2Z
	t9SqyVN/CrLpAiHsglalxhgpDb1JA4k3cQeCvDJ9/Z8NoMqLO4ZIA58pVFZW+Im4XnCErw26l/Z
	KaanI/vMceAEsXnlEvWRYJS60WXwbDCJdgMYg3EzaNMNqkDWHRFU1yPZIt/NyMLHNMkGYWKbeBE
	y+wey0+a8Qbh8HsPNMN22QpCwj1CZM3mW+Z38dKtci9AUpturlMXqZsRTU98VlanFCKXR3u2GLt
	P0Fmt3uGyurXPBaL7PapU058+H1Rmsq+EftnhNyNO0xyApGNDZZ6jKM/ADmHrK6FJj21wuKErt1
	REXiKpuliNzxeAKWWbX6ZuS9eUyLTeKmKhp+lri0cwEgEUmsXqAMyDe4Yqh38s3Cadg8l3GwiyG
	D+JKk4A==
X-Received: by 2002:a05:600d:d:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bd8d8c288dmr30190475e9.1.1797350131609;
        Tue, 15 Dec 2026 07:55:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm83055175e9.6.2026.12.15.07.55.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:55:31 -0800 (PST)
Message-ID: <4ebbea89-b7ea-4555-83f5-7d060961abb9@6wind.com>
Date: Tue, 15 Dec 2026 16:55:30 +0100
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
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Sabrina Dubroca <sd@queasysnail.net>, Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
 <ayFWqb2CbFa7azzv@krikkit>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <ayFWqb2CbFa7azzv@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 15/12/2026 à 16:03, Sabrina Dubroca a écrit :> 2026-12-09, 11:37:52 +0100,
Ralf Lici wrote:
>> Only xfrm_policy_insert and xfrm_set_default advance the IPv4 and IPv6
>> route generations. Deleting, flushing or expiring a policy does not, so
>> a route that a socket cached while an allow policy without templates
>> matched its flow keeps validating after that policy is removed, and the
>> socket keeps sending in plaintext although a policy requiring IPsec now
>> matches. xfrm_policy_insert also advances the generation before
>> unlinking the policy that the new one replaces, which can still be
>> matched until then, since the new policy can be linked behind it.
>>
>> Advance the generation once a policy is unlinked by a delete, once after
>> all policies are unlinked by a flush, and after the replaced policy is
>> unlinked by an insert. xfrm_policy_delete also runs from the policy
>> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
>> run once for each expiring policy, so leave it to a work item, which
>> coalesces the expiries into one walk in process context. Until the work
>> runs, an IPv6 socket can still send through a route cached while the
>> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
>> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
>> atomic_inc, so order the unlink before it. Socket policies
>> only apply to their own socket and are left out.
> 
> This looks correct, but some comments:
> 
> 
>> @@ -1589,16 +1608,13 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
>>  
>>  	__xfrm_policy_link(policy, dir);
>>  
>> -	/* After previous checking, family can either be AF_INET or AF_INET6 */
>> -	if (policy->family == AF_INET)
>> -		rt_genid_bump_ipv4(net);
>> -	else
>> -		rt_genid_bump_ipv6(net);
>> -
>>  	if (delpol) {
>>  		xfrm_policy_requeue(delpol, policy);
>>  		__xfrm_policy_unlink(delpol, dir);
>>  	}
>> +
>> +	/* Advance the route generation only once the replaced policy is gone */
>> +	xfrm_policy_bump_rt_genid(net, policy->family);
>>  	policy->index = delpol ? delpol->index : xfrm_gen_index(net, dir, policy->index);
>>  	hlist_add_head(&policy->byidx, net->xfrm.policy_byidx+idx_hash(net, policy->index));
>>  	policy->curlft.add_time = ktime_get_real_seconds();
>> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>>  				return pol;
>>  			}
>>  			__xfrm_policy_unlink(pol, dir);
>> +			xfrm_policy_bump_rt_genid(net, pol->family);
> 
> Depending on developers to add this every time they unlink a policy is
> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
> (at least not in its current form), but we at least need something to
> prevent us from re-introducing the bug because "oops I forgot" (yeah,
> sashiko would probably catch it, but ¯\_(ツ)_/¯).
> 
> It can be in a separate patch, but then there's a 50/50 chance that it
> never gets done.
I agree (I hesitated to say so).

Maybe a third arg (bool bump) to __xfrm_policy_unlink() would do the job, so at
least a new user has to ask himself which value should be put.

Regards,
Nicolas
