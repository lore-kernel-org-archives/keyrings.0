Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798879649;
	b=WnmT/SOVEaPdwXeDp54z0Lhf/IGGInxqHVxWwBTG02WM1F6WW0WQUmAXnXoh00z0V+yK
	 /a+EBGVe2G4IgVjjWw1VxxlygZ5APV5JGAm79aD9TCZrIbhEGO3FN9RzazGdRy2Ndd2j1
	 Za1z7E9HbAzMcZ3hMNOFe2smP9GlTKYR9GPiT7hJGrEBXzK55gxN6jysokEM8/VuXWab5
	 rqtaZhxq9Fb9zdKqKN4lDrLhfqUgvrpjmtqNz+ffOl/LiQEAIFJwYoonVcnlF9DZytUSU
	 Ieg/flOb+oWichjx1uz5vnkBjZNHLZeGF3mDtC0c8iHOr9AR9ASg97DTx/1yzD/9jIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879649;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aDuJOQyI8Abh0nZ40dLWQzICPonn5t/3H8UBQkND8oA=;
	b=cBc1YBw2eC7WpzNkkI1pxuu//F6kHZCApg1HksV2Xsmnnms3dNAJH8laOrmURaxJTApv
	 ikg/V2LCZNuUq+8G0pzkLxeGh1SRKVF8roeq6hDlv0wZHJuipfytSf2zzfPFZyizwrf3H
	 60hBfoG3QlTmencM2XXFkwOiNP52vt83IAHD+O1TLdykfozQl0xUWv5m0+txnj30oifmG
	 qWE74QtoLkLoOT3wS3bM43AG2Vmr13ToQ8sl5ry1k5lkGLWBXUazkRwV41roSl5T+/yEo
	 iicurhfnPok9/1e1p0Bkpey7hmJxHM8AHF6uiyFliDOhhNPECSzqIZHRfeBkfTbNAOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngYZTxpS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB35606A31F;
	Sat,  2 Jan 2027 08:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngYZTxpS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798879649;
	b=SqMMjuGSSw/SF6QfHOqEh3GIVeDzGrsqjpcIF6xu2WiLakeS2vb+S9E+IkrGi2j6pRyI
	 3hF+SYr+4vFFkBteIF46Ti25uZTp6ER6JmlCsFiZtuMoVsmkLlTkpaIUETRCrdX3jcsGA
	 T8LF9n5ZZq/Xb/A7Ir25V7U1hhyUaQOakqz0Dwhkhwve9Ig1/Xzgy78sJ9m2Lv3aRkAV+
	 xTVKuNTbRgNheAqyl61/oTtlHW42e4Ii2pePXUYWjwVpwGXnCMV9oVz+0OrjZucX6TBHD
	 vmPigv4Ap3SiVr+Gpnc1AZGdS7L5RFvDST5E9675yk8bzoJM8B6UcEknd6UnGl6/zoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798879649;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aDuJOQyI8Abh0nZ40dLWQzICPonn5t/3H8UBQkND8oA=;
	b=Aiqa2bbjp7vS3xxz0g967MHrhAj5e0Ljze8ySuO7LSemIobi5GgqC9c2GmlgYdR45EWc
	 28VgblA8Ituw7hLKykmI4I2I/4qBiF6rJ6qyzyjcbp4UDJcf9V0aNC/9UuFDeQ7yZLhJw
	 5aVoTS5gAXUlrwUFGSPukJxg3JYGKVoW6wvSSITuKmhfghKPjRCyH0cf4Yoo+IMgJoSPv
	 FFIjn/1y2yqjZclgS3+1n/ldHEYD8YbAKWKa8sHeLfxYLgLnIfqE2eWZT8s1mcdpI6t+v
	 L4SwwUQ0mKqDQtkq3zq3cVWQkKAZeflPraf54jHOqJhlzT9cz8VW/LzbZiwzpj/LhIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 11DC61F000C4;
	Sat,  2 Jan 2027 08:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879649;
	bh=aDuJOQyI8Abh0nZ40dLWQzICPonn5t/3H8UBQkND8oA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ngYZTxpSHf4VHdlWPYjUW4EfE6Oc0vWoKBAJDz6uEpzm09DXX7yfze2zFFnTPAMR7
	 Ybx+/dqRQdKCqxlFi1I76/UJOlTWM7EjErA2rkVBmDahsMkJQ0bvneAulZuJkobJrH
	 3nI4MrVE9nII8JLx+Pp1yBBzKHEDjBpPaTktokZliaVsJ6Cp9hdXdr9uA29sd7UsZJ
	 3U7d0D91ePgggRy81DT/LmDIMrjt9DfPZ8NNf1s85fB1lSLjDSVMAQwSTguGzfD8aR
	 /9ar5pHDYOunlSidhwf1pu/AvMbRSuvkW53XisGOiaCNTkuUcvdApCwTIpXr4LieS1
	 cqc1qppmIYPtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 991BA594F3;
	Sat,  2 Jan 2027 08:47:28 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Subject: [PATCH RESEND 0/2] insert-sys-cert: fix certificate comparison and
 System.map lookup
Date: Sat, 02 Jan 2027 11:47:28 +0300
Message-Id: <20270102-insert-sys-cert-fixes-v1-0-3b2a340ace84@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKC5OGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwMj3cw8oI4S3eLKYt1kECMtsyK1WNfYwtwyNcnYKNUkzVAJqLegKBU
 sAdQarRTkGuzq56IUCxEvLk3KSk0uARmqVFsLAFypfAiBAAAA
X-Change-ID: 20270102-insert-sys-cert-fixes-3879eb32e4f1
To: jarkko@kernel.org, zohar@linux.ibm.com, dhowells@redhat.com
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798879648; l=853;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=rZ3IM5d0WE3U4s82Q7I309FHRoTF0qKcxB4Igdj7npk=;
 b=RGX6fccQz4HOeDIh/Dn9SbFa3CIochoyh4Y1DIrsNgsEZ2K3Tp/rZ+gVMyAssCkohv4pOiq75
 8nOELxT4d6ICag82Pn/YtJrKMfbhyjR60GcfE0Fruyc+L/O/1Xnw9/X
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com

Two fixes for scripts/insert-sys-cert.c:

- Compare stored and new certificates with memcmp() instead of strncmp(),
  so DER data containing NUL bytes is compared in full.
- Match System.map symbol names exactly instead of with strstr(), so
  system_extra_cert is not confused with system_extra_cert_used.

Resending because the first posting was rejected by the vger lists for
containing an HTML part. No changes.

---
Emir Faruk Topal (2):
      insert-sys-cert: compare certificates with memcmp()
      insert-sys-cert: match System.map symbol names exactly

 scripts/insert-sys-cert.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-insert-sys-cert-fixes-3879eb32e4f1

Best regards,
--  
Emir Faruk Topal <topalemirfaruk1@gmail.com>


