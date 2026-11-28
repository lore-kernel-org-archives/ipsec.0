Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795878428;
	b=p+UeAKJRX9WcNTEy6XtesiH6KCceskSKRbZqzoXj2AOrRwUd/eEtZBvyHHD7rMZw5N6p
	 iKUd60Eb+zksD/FkM1m4ShkXzkzV2VsLYSDTBKEZm07+GmQgX6NTiuC/GlBBJumlzfJ+s
	 Y3XC4Mj8SoVpbxPa7FmhmXdokC13aoaWrmZf2zTi+XsMfWe5UuyruefX58BIhzM+VWdY3
	 05kCvkzMXIXIQrDwHPjYlgVxZ2v0CVTnGn/G4d7Mlhm6YJwmybnuKbLmDwEokGBRACIaP
	 I0D6IF0+v+tybTQgeXP2j3v1tyfRrtCcuw1X8AtqtNu8OYLBXaGugQqUfRhSfDW7rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795878428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ClVtae2khtb19o1Dql7h8VoV1Wj0/r3koaDJkVoEQdU=;
	b=Jawp3oD+5Q50XnKhtlg7cvyFQ8CxumQpDo80U7zli4DraKvZj0ncEfN8aGO7HV+h3Imy
	 465MvRume/cdTv7GF0iyBCGeO9mbyQ2wFyxDKyTphZnmn1saiUuoUwtVAwzjE2h/JXy/X
	 YsvHtlJN8deX/d2/DcE7qTdIdNJDFVMBWBS+KayOs/dPcmr9lCyDl7/hQqm8rmiP8s0hW
	 s7jDyhj1w9lXIv+AgAMArt6MBq/G22tbR1ZGdiqLso0TTJAakgXXbaUaJo1bZMAp4j/GD
	 gxtuJJpAQpxBQTqyLY/uuYOlfVBxg8Sqff7AQn8SmA99VvhD98KmVpZjucYyFGGVKzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IoEcZh8w;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD83606A324
	for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 15:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD83606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IoEcZh8w
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5188e4980fso585781566b.2
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 07:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795878426; x=1796483226; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ClVtae2khtb19o1Dql7h8VoV1Wj0/r3koaDJkVoEQdU=;
        b=IoEcZh8wirwkTL1/RGnk8ZKfPH9r1rz5dcA0+bSHkX4HzwD1Qeb3Mu2mjHMzz3p+ew
         ZA2nKLDOXqPO97hN8ImmPMPKHIGI7ZmKvfkJtfU55op9cLb7KKfgB+Fhzw1KYZ2nvg2B
         gN5mNMaySTCKFeKs4v3Pwhv0z0Ena91UkyTdGl3w0iqGINXcVwSspP3Ze92aIklmFZlD
         c/1jD6LhPghJN/+h50ho5TcvtKjbtXRJSTPDfrpw2wPzJT95sZ3yBqM3ie0g3HHtGRNY
         qiFTjp1CXt8Sa7gXgRLd1ISRJYEoL+aPqYDZRFxzjvxLHsoumzkNXU/iY+lfe4C/KcMe
         rRDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795878426; x=1796483226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClVtae2khtb19o1Dql7h8VoV1Wj0/r3koaDJkVoEQdU=;
        b=UnmW3082IrGxuRJp7nBIhPuKZb36nkyXPNSJVhsG23mNKO1bEp4W2HVA/ND0UndGOF
         whFyzG6TE2rJN6FWODXd5dvJ9dDi4TLHBig9lWbd8n+s8bnMnXnlYwaWLCS6wdP7ROg5
         h8mx0pseTggamuVhBYb9e94iCg2KJ8FauTi3C4JF8R7whvaqF3IAWN/qiFMvXQC33++Y
         yA1Pixp0CO89MIvU8mdm5LhOFkhSqIWqBrX309PRgsEo7HjQJ7HHrJAfWiARkjEQ+33T
         NEFW1uvmRrsB45kQve9/nbDefyEixsZCL2lIZ2NwAcFUXintpGKSWFmgGRsY/kyQy42E
         6iaw==
X-Forwarded-Encrypted: i=1; AL+hErFedxh5mGB2dzNgqCbFWZUCMADpZ0sTgr7c342cy2xqFRzq6pSeMuq3dTDl718hpdBvdXvdPw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+55giZA81cmcjDs8O5IMdBsZvh3Fptf6jbsIBOd0KutGjvFQAG
	vF9kUZva5Bi6fbmBQieVrsb6qyba9mtb3GzlSe3058uDzm9oK4N3iHkSiQhhGC+HrQ==
X-Gm-Gg: AZFdTZdnDx1iMaRUnsk7oZWH0UBjR2XQ6TnAeR6gyD/sLqsktR+vZHnWMFIUu7sf9Wr
	KYyHY/bBiX5eRjJyf5Z93cmdElEmjiUcU300PBVfpgM8nlMCp+I9vYmk8DovAz+6wwNNmqsqRPU
	YrRDRAbq3Ud6nb3c6nWuipPQEG2+l4km9mLpdUqVlco3nxDY/9n4oHUgPIIUn64bWpEr/aqJhSm
	+QaEmB8reW9zN++/2RzH4+RzT/CiIQ5VuzNO/qkQv59r4eBwZJXGhtdvsOZ9sGA4b7mE3N2BTKj
	TDk+5/LsjZPA2B+su7fEcDDbYnqnlAv/ly90igPaljo0F7jtwEzt0up/bNLKkqsLolOI8kXAkhu
	D0gITRaW5pWUeN+ss1qqthw0Kau1xWCeblA51cVSdHh2u409WqZMjZS5J++QIlF5vsT738TOYVd
	qSHnlQ2JBoMCqRIkATr7bN6seDteTANInrGhu4KrambWFJH7NM70wr7GRJnsKob6sjO5xHuM7Qg
	sAI6u4D/TjpW8WwNTg1IvG8eN7OVMn6LVGltHNjdkWicoxBw7ICFEx0pC+kWrwWu39/8qQg18qV
	cshTl0mVVpLPGSDRaCOwj25xUx9PkTgPyXOlRHZgozq8dIlO3fqJaU4Kp4FDef0bWHwn5Cbq1cs
	jcbDEI/tShIKpEhRpyTzGZllFUZTjfa0uj3gkDFay0j393ESsuX9+JN41WG1S/ZYoBrmicBlNpg
	R0coDAYYIU8tWnudUIBgT+eC10iXGKFxDRisp0LGm6D+Ym1G7WBoOL0NylJYIrZbgfNKqMyuGbK
	NlVwlqUzwle1kD+uI4y7d8f36psnFLI9s7mMsbsMxpCNsPQ6mi01ZxvsE+rY1g4f43tjfnuVm8z
	6tzEnu1Ddow/ow==
X-Received: by 2002:a17:906:f8d2:b0:c50:bf14:8eb1 with SMTP id a640c23a62f3a-c513a84d84emr1751678766b.14.1795878426093;
        Sat, 28 Nov 2026 07:07:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm965372266b.37.2026.11.28.07.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:07:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	richardbgobert@gmail.com,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/2] selftests: net: check TCP IP IDs across tunnels after GRO and GSO
Date: Sat, 28 Nov 2026 16:07:08 +0100
Message-ID: <20261128150708.2702219-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e07adc3e-838a-4c46-a56c-eb47bb9e77f4@redhat.com>
References: <cover.1795284858.git.julius@bairaktaris.de> <2f75527eb49d7d4ffec32a61fd7dd080673dc57f.1795284858.git.julius@bairaktaris.de> <e07adc3e-838a-4c46-a56c-eb47bb9e77f4@redhat.com>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/26/26 10:51, Paolo Abeni wrote:
> This test is very unstable:
> https://netdev.bots.linux.dev/flakes.html?tn-needle=tcp-fixed

Every failing run reports missing segments; no ID check failed. The
receiver read a plain AF_PACKET socket with the default receive buffer,
and packet_rcv() dropped the frames that no longer fit when a burst
arrived while the receiver was not scheduled. v4 reads a PACKET_RX_RING
with room for all frames of a case and fails the case if the socket
drops a frame:
https://lore.kernel.org/netdev/cover.1795869698.git.julius@bairaktaris.de/

pw-bot: cr

Julius
